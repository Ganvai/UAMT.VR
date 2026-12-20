if (!isServer) exitWith {};

params ["_pos","_dir","_side","_hfsIndex","_player",["_createMarker",true]];

private _ok = false;
isNil {
	private _el = (missionNameSpace getVariable ["hfsArray",[]]) param [_hfsIndex,[]];
	if ((missionNameSpace getVariable ["hfsStatus",0]) < 2 && {count _el > 2} && {(_el select 1) > 0} && {(_el select 2) > 0}) then {
		missionNameSpace setVariable ["hfsStatus",2,true];
		_ok = true;
	};
};
if (!_ok) exitWith {};

_hfsArray = missionNameSpace getVariable ["hfsArray",0];

_heloClass = (_hfsArray select _hfsIndex) select 0;
_heloCount = (_hfsArray select _hfsIndex) select 1;
_duration = getMissionConfigValue "hfsDuration";
_penalty = false;

(_hfsArray select _hfsIndex) set [2,(((_hfsArray select _hfsIndex) select 2) - 1 )];
missionNameSpace setVariable ["hfsArray",_hfsArray,true];

_heloCfg = configfile >> "cfgvehicles" >> _heloClass;
_heloPos = _pos getPos [getMissionConfigValue "hfsDistance",_dir];
_heloArr = [];
_heloVehArr = [];
_heloGrpArr = [];

_hfsCount = (missionnamespace getVariable  ["hfsCount",0]) + 1;
missionNameSpace setVariable ["hfsCount",_hfsCount,true];

private _hfsMrk = "";
if (_createMarker) then {
	_hfsMrk = format ["_USER_DEFINED hfsMrk%1",_hfsCount];
	_hfsMrkText = format ["Heli Firesupport %1",_hfsCount];
	createMarker [_hfsMrk,_pos];
	_hfsMrk setMarkerAlpha 1;
	_hfsMrk setMarkerType "hd_destroy_noShadow";
	_hfsMrk setMarkerText _hfsMrkText;
};

["Be advised: Helicopters are en route to your position.","msg_hfsEnRoute",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

sleep (2 + getMissionConfigValue "hfsDelay");

// Spawning Helicopters
for "_i" from 1 to _heloCount do {
	_heloSpawnArr = [_heloPos,(_dir + 180),_heloClass,_side] call bis_fnc_spawnVehicle;
	
	_heloArr pushback _heloSpawnArr;
	_heloVehArr pushback (_heloSpawnArr select 0);
	_heloGrpArr pushback (_heloSpawnArr select 2);
	
	_wp1 = _heloSpawnArr select 2 addWaypoint [_pos, 0];
	_wp1 setWaypointType "SAD";
	_wp1 setWaypointBehaviour "AWARE";
	
	sleep 5;
};

waitUntil {sleep 0.5; {_x distance2D _pos < 1000} count _heloVehArr > 0  || {canMove _x} count _heloVehArr == 0};

private _lost = [];
{
	if (not canMove _x) then {
		deleteVehicleCrew _x;
		_x setDamage 1;
		
		if (getMissionConfigValue "hfsRespawn" == "false") then {
			(_hfsArray select _hfsIndex) set [1,(((_hfsArray select _hfsIndex) select 1) - 1 )];
			
			if (((_hfsArray select _hfsIndex) select 1) == 0) then {
				(_hfsArray select _hfsIndex) set [2,0];
			};
		};
		
		_penalty = true;
		
		_lost pushback _forEachIndex;
	};
} forEach _heloVehArr;

_heloVehArr = _heloVehArr - _lost;

missionNameSpace setVariable ["hfsArray",_hfsArray,true];

if ({alive _x} count _heloVehArr == 0) exitWith {
	deleteMarker _hfsMrk;
	[_hfsIndex,_side,_player] spawn UAMThfs_fnc_hfsDestroyed;
};

["All units: Helicopters arriving at target area.","msg_hfsArrive",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

_timer = time;

waitUntil {sleep 1; time - _timer > _duration || {canMove _x} count _heloVehArr == 0};

_lost = [];

{
	if (not canMove _x) then {
		deleteVehicleCrew _x;
		_x setDamage 1;
		
		if (getMissionConfigValue "hfsRespawn" == "false") then {
			(_hfsArray select _hfsIndex) set [1,(((_hfsArray select _hfsIndex) select 1) - 1 )];

			if (((_hfsArray select _hfsIndex) select 1) == 0) then {
				(_hfsArray select _hfsIndex) set [2,0];
			};
		};
		
		_penalty = true;
		
		_lost pushback _forEachIndex;
	};
} forEach _heloVehArr;

_heloVehArr = _heloVehArr - _lost;

missionNameSpace setVariable ["hfsArray",_hfsArray,true];

if ({alive _x} count _heloVehArr == 0) exitWith {
	deleteMarker _hfsMrk;
	[_hfsIndex,_side,_player] spawn UAMThfs_fnc_hfsDestroyed;
};

missionNameSpace setVariable ["hfsStatus",3,true];

["Be advised: Helicopter-Element is Bingo fuel and RTB.","msg_hfsBingo",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

{
	if (alive (_x select 0)) then {
		[_x,_heloPos] spawn {
			params ["_heloArrActual","_heloPos"];
			
			_heloVehicle = _heloArrActual select 0;
			_heloCrew = _heloArrActual select 1;
			_heloGrp = _heloArrActual select 2;


			{				
				_x SetBehaviour "CARELESS";
				_x setCombatMode "BLUE";			
			}forEach _heloCrew;
				
			_wp2 = _heloGrp addWaypoint [_heloPos, 0];
			_wp2 setWaypointType "MOVE";
			_wp2 setWaypointCombatMode "BLUE";
			_wp2 setWaypointBehaviour "CARELESS";
			
			deleteWaypoint [_heloGrp, 0];
			
			_y = count waypoints _heloGrp;
			
			_heloGrp setCurrentWaypoint [_heloGrp, _y - 1];
		};
	};
} forEach _heloArr;

waituntil {sleep 1; {_x distance2D _heloPos < 100} count _heloVehArr > 0 || {canMove _x} count _heloVehArr == 0};

_lost = [];

{
	if (not canMove _x) then {
		deleteVehicleCrew _x;
		_x setDamage 1;
		
		if (getMissionConfigValue "hfsRespawn" == "false") then {
			(_hfsArray select _hfsIndex) set [1,(((_hfsArray select _hfsIndex) select 1) - 1 )];
		
			if (((_hfsArray select _hfsIndex) select 1) == 0) then {
				(_hfsArray select _hfsIndex) set [2,0];
			};
		};
		
		_penalty = true;
		
		_lost pushback _forEachIndex;
	};
} forEach _heloVehArr;

_heloVehArr = _heloVehArr - _lost;

missionNameSpace setVariable ["hfsArray",_hfsArray,true];

if ({alive _x} count _heloVehArr == 0) exitWith {
	deleteMarker _hfsMrk;
	[_hfsIndex,_side,_player] spawn UAMThfs_fnc_hfsDestroyed;
};

{
	deleteVehicleCrew (_x select 0);
	deleteVehicle (_x select 0);
	deleteGroup (_x select 2);
} forEach _heloArr;

deleteMarker _hfsMrk;

_cooldown = getMissionConfigValue "hfsCooldown";
if (_penalty) then {
	_cooldown = _cooldown + getMissionConfigValue "hfsPenalty";
};

sleep _cooldown;

private _any = (missionNameSpace getVariable ["hfsArray",[]]) findIf {(_x select 1) > 0 && (_x select 2) > 0} > -1;
missionNameSpace setVariable ["hfsStatus",[4,0] select _any,true];

if (_any) then {
	["All Units be advised: Helicopters are standing by for fire support.","msg_hfsAvailable",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
} else {
	["No rotary wing elements remaining. Helicopter firesupport not available.","msg_hfsEnd",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
};
