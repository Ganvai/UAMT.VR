//----------------------------------------------------------------------------------------------------
//----------------------------------------------------------------------------------------------------
//
//			Ambush
//
// Makes a group prepare for an ambush. The units hold position (lying down, not moving, not firing)
// until the trigger is activated, a player (or enemy AI) comes inside the aggro distance, or the group
// is attacked (suppressed, hit or one of the units is killed by an enemy). Then the units are released.
// Trigger activated or group attacked: the group gets a waypoint on the trigger position.
// Enemy inside the aggro distance: the group attacks this enemy (search and destroy waypoint on the
// position of the closest enemy) and does not go to the trigger position.
//
// The trigger should mark the position where the ambush takes place. Run this on the server and make
// sure the group is local to the server (Headless Client is not supported).
//
// _group : GROUP - Group that goes into ambush mode
// _trigger : OBJECT - Trigger the group waits for to be activated to start the ambush
// _aggroDistance : NUMBER - Optional - Default: 50 - Radius around the group leader. If an enemy is in this radius, the group attacks him and does not go to the trigger position
// _wpType : STRING - Optional - Default: "SAD" - Waypoint type the group uses to approach the trigger position (not used when the group attacks an enemy)
// _aiIgnore : BOOL - Optional - Default: true - Sets all units of the group captive until the ambush starts, so enemy AI ignores them
// _aiActivateDist : BOOL - Optional - Default: false - If true, enemy AI also activates the ambush when it is inside the aggro distance.
//                   Default false is recommended, because true costs more performance. On false only players activate the ambush by distance.
//
// Example:
// [_group,_trigger,100,"SAD",true,false] spawn UAMT_fnc_ambush;
//
//----------------------------------------------------------------------------------------------------
//----------------------------------------------------------------------------------------------------

// The function waits, so it has to run scheduled
if (!canSuspend) exitWith { _this spawn UAMT_fnc_ambush; };

params [["_group",grpNull,[grpNull]],["_trigger",objNull,[objNull]],["_aggroDistance",50,[0]],["_wpType","SAD",[""]],["_aiIgnore",true,[true]],["_aiActivateDist",false,[true]]];

if (isNull _group || {isNull _trigger}) exitWith {
	diag_log "UAMT ambush: Group or trigger missing.";
};

// Ambush is already prepared for this group
if (_group getVariable ["UAMT_ambushActive",false]) exitWith {};
_group setVariable ["UAMT_ambushActive",true];
_group setVariable ["UAMT_ambushAlert",false];
_group setVariable ["UAMT_ambushSource",objNull];

// Side is saved now: side of a captive or dead unit is civilian, so it can't be read from the unit later
private _side = side _group;
_group setVariable ["UAMT_ambushSide",_side];
private _position = getPosATL _trigger;

// Hit and Suppressed: instigator is element 3. Killed: instigator is element 2.
// The handlers only set a flag, the loop below releases the group.
private _codeHit = {
	private _group = (_this select 0) getVariable ["UAMT_ambushGroup",grpNull];
	private _instigator = _this select 3;
	if (isNull _group || {_group getVariable ["UAMT_ambushAlert",false]}) exitWith {};
	if (isNull _instigator || {[_group getVariable ["UAMT_ambushSide",civilian],side group _instigator] call BIS_fnc_sideIsEnemy}) then {
		_group setVariable ["UAMT_ambushSource",_instigator];
		_group setVariable ["UAMT_ambushAlert",true];
	};
};
private _codeKilled = {
	private _group = (_this select 0) getVariable ["UAMT_ambushGroup",grpNull];
	private _instigator = _this select 2;
	if (isNull _group || {_group getVariable ["UAMT_ambushAlert",false]}) exitWith {};
	if (isNull _instigator || {[_group getVariable ["UAMT_ambushSide",civilian],side group _instigator] call BIS_fnc_sideIsEnemy}) then {
		_group setVariable ["UAMT_ambushSource",_instigator];
		_group setVariable ["UAMT_ambushAlert",true];
	};
};

{
	_x disableAi "MOVE";
	_x disableAI "PATH";
	_x disableAI "FIREWEAPON";

	_x setUnitPos "DOWN";

	if (_aiIgnore) then {
		_x setCaptive true;
	};

	_x setVariable ["UAMT_ambushGroup",_group];

	// Handler IDs are saved, so only these handlers are removed later (not the ones of other scripts)
	_x setVariable ["UAMT_ambushEH",[
		["Suppressed",_x addEventHandler ["Suppressed",_codeHit]],
		["Hit",_x addEventHandler ["Hit",_codeHit]],
		["Killed",_x addEventHandler ["Killed",_codeKilled]]
	]];
} forEach units _group;

// Sides that are hostile to the ambush group (only needed if enemy AI activates the ambush)
private _enemySides = [west,east,independent] select {[_side,_x] call BIS_fnc_sideIsEnemy};

// Enemy that activated the ambush by distance (stays objNull if the trigger or an attack activated it)
private _enemy = objNull;

waitUntil {
	sleep ([0.5,1] select _aiActivateDist);

	private _release = false;

	if (units _group isEqualTo []) then {
		// Whole group is dead
		_release = true;
	}
	else {
		private _leader = leader _group;

		if (_group getVariable ["UAMT_ambushAlert",false] || {triggerActivated _trigger}) then {
			_release = true;
		}
		else {
			if (_aiActivateDist) then {
				private _enemies = (allUnits inAreaArray [getPosATL _leader,_aggroDistance,_aggroDistance]) select {side group _x in _enemySides};
				if (count _enemies > 0) then {
					private _distances = _enemies apply {_leader distance _x};
					_enemy = _enemies select (_distances find (selectMin _distances));
					_release = true;
				};
			}
			else {
				private _near = allPlayers select {alive _x && {_leader distance _x < _aggroDistance}};
				if (count _near > 0) then {
					private _distances = _near apply {_leader distance _x};
					_enemy = _near select (_distances find (selectMin _distances));
					_release = true;
				};
			};
		};
	};

	_release
};

private _source = _group getVariable ["UAMT_ambushSource",objNull];
if (isNull _source) then {
	_source = _enemy;
};

{
	_x enableAI "MOVE";
	_x enableAI "PATH";
	_x enableAI "FIREWEAPON";

	_x setUnitPos "AUTO";

	if (_aiIgnore) then {
		_x setCaptive false;
	};

	if (!isNull _source) then {
		_x reveal [_source,4];
	};
} forEach units _group;

// Remove only the handlers of this function (dead units are not in "units _group", their handlers do no harm)
{
	private _unit = _x;
	{
		_unit removeEventHandler _x;
	} forEach (_unit getVariable ["UAMT_ambushEH",[]]);
	_unit setVariable ["UAMT_ambushEH",nil];
	_unit setVariable ["UAMT_ambushGroup",nil];
} forEach (units _group);

_group setVariable ["UAMT_ambushActive",nil];
_group setVariable ["UAMT_ambushAlert",nil];
_group setVariable ["UAMT_ambushSource",nil];
_group setVariable ["UAMT_ambushSide",nil];

if (units _group isEqualTo []) exitWith {};

if (!isNull _enemy) then {
	// Enemy came too close: attack him, don't go to the trigger position
	private _wp = _group addWaypoint [getPosATL _enemy,0];
	_wp setWaypointType "SAD";
	_wp setWaypointBehaviour "COMBAT";
}
else {
	private _wp = _group addWaypoint [_position,0];
	_wp setWaypointType _wpType;
};
