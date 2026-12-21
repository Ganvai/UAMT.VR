//--------------------------------------------------------------------------------------------------------------------------
// Helicopter insertion control (server only)
// Called by UAMTins_fnc_insDialogHeloCall. Creates markers and tasks, starts the execution script and waits until all players
// are aboard one of the helicopters or the insertion is cancelled.
//
// PARAMETERS:
// _insHeloArray = ARRAY - One entry per helicopter: [vehicle, name, [waypoint markers]]
// _side = SIDE - Optional - Default: west - Side of the player who ordered the insertion (used for message colors)
//--------------------------------------------------------------------------------------------------------------------------

if (!isServer) exitWith {};

params ["_insHeloArray",["_side",west]];

// Atomic check so two players confirming at the same time can not start the insertion twice
private _free = false;
isNil {
	if !(missionNameSpace getVariable ["insServerActive",false]) then {
		missionNameSpace setVariable ["insServerActive",true];
		_free = true;
	};
};
if (!_free) exitWith {};

private _customAudio = (getMissionConfigValue "insCustomAudio" == "true");

private _insHeloVeh = [];
{
	_insHeloVeh pushBack (_x select 0);
} forEach _insHeloArray;

// Pilot message
if (getMissionConfigValue "supportMessages" == "true") then {
	private _sound = ["Radio","msg_heloReady"] select _customAudio;
	["Helicopters are standing by and waiting for you.","Pilot",_sound,_side] call UAMT_fnc_quickMsg;
};

// Create task for the players
private _title = "Board Helicopter";
private _description = "Board Insertion Helicopter to start the Mission. ALL Soldiers have to be on one of the helicopters.";
private _waypoint = "";

[true, "task00boardVehicle", [_description, _title, _waypoint], ((_insHeloArray select 0) select 0), true] call BIS_fnc_taskCreate;

private _heloMarkers = [];

{
	private _markerName = format ["Insertion Helo %1",(_forEachIndex + 1)];
	createMarker [_markerName, _x select 0];
	_markerName setMarkerType "hd_dot";
	_markerName setMarkerText _markerName;

	_heloMarkers pushBack _markerName;
} forEach _insHeloArray;

private _introSequence = "none";
if (getMissionConfigValue "insIntro" == "true") then {
	_introSequence = "scripts\UAMTScripts\insertion\insIntroHelis.sqf";
};

// Start the execution script (runs on the server)
[_insHeloArray,getMissionConfigValue "insHeloDoors",_side,_introSequence,getMissionConfigValue "supportMessages",getMissionConfigValue "supportControlName",_customAudio] execVM "scripts\UAMTScripts\insertion\heloExecute.sqf";

waitUntil {sleep 1; {vehicle _x in _insHeloVeh} count (call BIS_fnc_listPlayers) == count (call BIS_fnc_listPlayers) || missionNameSpace getVariable ["insertionCancel",false]};

{
	deleteMarker _x;
} forEach _heloMarkers;

if (missionNameSpace getVariable ["insertionCancel",false]) exitWith {
	["task00boardVehicle",true,true] call BIS_fnc_deleteTask;

	// Delete the waypoint markers of all helicopters
	{
		{
			deleteMarker _x;
		} forEach (_x select 2);
	} forEach _insHeloArray;

	{
		private _veh = _x;

		// Move all players out of the vehicle
		{
			if (isPlayer _x) then {
				_x moveOut _veh;
			};
		} forEach (crew _veh);

		// Close all doors of the helicopter
		{
			_veh animateDoor [_x,0];
			_veh animate [_x,0];
		} forEach (getMissionConfigValue "insHeloDoors");

		_veh lock true;
	} forEach _insHeloVeh;

	// EditCancel waits for this flag (and the one from the execution script) and resets all flags itself
	missionNameSpace setVariable ["insControlCancelled",true,true];
};

missionNameSpace setVariable ["insBoarded",true,true];
missionNameSpace setVariable ["missionStarted",true,true];

["task00boardVehicle", "SUCCEEDED"] call BIS_fnc_taskSetState;
["taskInsPrep", "SUCCEEDED"] call BIS_fnc_taskSetState;
["taskInsPrepLoadouts", "SUCCEEDED"] call BIS_fnc_taskSetState;
["taskInsPrepMethod", "SUCCEEDED"] call BIS_fnc_taskSetState;
["taskInsPrepTime", "SUCCEEDED"] call BIS_fnc_taskSetState;
