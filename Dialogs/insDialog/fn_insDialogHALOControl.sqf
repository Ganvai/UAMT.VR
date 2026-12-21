//--------------------------------------------------------------------------------------------------------------------------
// HALO insertion control (server only)
// Called by UAMTins_fnc_insDialogHALOCall. Prepares the HALO aircraft, creates the markers and tasks, starts the execution script
// and waits until all players are aboard or the insertion is cancelled.
//--------------------------------------------------------------------------------------------------------------------------

if (!isServer) exitWith {};

params ["_haloPos","_haloDir",["_side",west]];

// Atomic check so two players confirming at the same time can not start the insertion twice
private _free = false;
isNil {
	if !(missionNameSpace getVariable ["insServerActive",false]) then {
		missionNameSpace setVariable ["insServerActive",true];
		_free = true;
	};
};
if (!_free) exitWith {};

private _haloVeh = missionNameSpace getVariable [(getMissionConfigValue "insHALOVeh"),objNull];
private _grpHalo = group _haloVeh;
private _dir = _haloDir getDir _haloPos;
private _customAudio = (getMissionConfigValue "insCustomAudio" == "true");

createMarker ["insHALOMrk",_haloPos];
"insHALOMrk" setMarkerAlpha 1;
"insHALOMrk" setMarkerType "hd_destroy_noShadow";
"insHALOMrk" setMarkerText "HALO Drop Pos";

createMarker ["insHALODirMrk",_haloDir];
"insHALODirMrk" setMarkerAlpha 1;
"insHALODirMrk" setMarkerType "hd_arrow_noShadow";
"insHALODirMrk" setMarkerText "HALO Approach Vector";

"insHALODirMrk" setMarkerDir _dir;

_haloVeh lock false;

_grpHalo setBehaviour "CARELESS";

// Task: board the aircraft
private _title = "Board HALO Aircraft";
private _description = "Board the Aircraft for HALO Jump to start the Mission. ALL soldiers must be in the HALO aircraft.";
private _waypoint = "";

[true, "task00boardVehicle", [_description, _title, _waypoint], _haloVeh, true] call BIS_fnc_taskCreate;

private _haloMarker = createMarker ["HALO Aircraft", _haloVeh];
_haloMarker setMarkerText "HALO Aircraft";
_haloMarker setMarkerType "hd_pickup_noShadow";

// Pilot message
if (getMissionConfigValue "supportMessages" == "true") then {
	private _sound = ["Radio","msg_HALOReady"] select _customAudio;
	["HALO Aircraft is ready and waiting for you. Get your parachutes and board the Aircraft.","Pilot",_sound,_side] call UAMT_fnc_quickMsg;
};

private _haloCrate = missionNameSpace getVariable [(getMissionConfigValue "parachuteCrate"),objNull];

// Task: get a parachute (different procedure with and without BackpackOnChest)
if (isClass(configFile >> "cfgPatches" >> "BackpackOnChest")) then {
	_title = "Pack a Parachute";
	_description = "Grab a Parachute from the crate. Put your backpack on chest before!";
}
else {
	_title = "Parachute at the Drop Crate";
	_description = "Your equipment is to heavy to jump with it. Store it in the deployed crate and exchange it for a Parachute.<br/><br/>The crate will be dropped in the Drop Zone. There you can retrieve your gear.";
};

[true, "taskinsParachute", [_description, _title, _waypoint], _haloCrate, true] call BIS_fnc_taskCreate;

private _introSequence = "none";
if (getMissionConfigValue "insIntro" == "true") then {
	_introSequence = "scripts\UAMTScripts\insertion\insIntroHalo.sqf";
};

// Start the execution script (runs on the server)
[_haloVeh,getMissionConfigValue "insHALODoors",_haloPos,_dir,52,_haloCrate,_side,_introSequence,getMissionConfigValue "supportMessages",_customAudio] execVM "scripts\UAMTScripts\insertion\HALOexecute.sqf";

waitUntil {sleep 1; {_x in _haloVeh} count (call BIS_fnc_listPlayers) == count (call BIS_fnc_listPlayers) || missionNameSpace getVariable ["insertionCancel",false]};

deleteMarker _haloMarker;

if (missionNameSpace getVariable ["insertionCancel",false]) exitWith {
	["task00boardVehicle",true,true] call BIS_fnc_deleteTask;
	["taskinsParachute",true,true] call BIS_fnc_deleteTask;

	deleteMarker "insHALOMrk";
	deleteMarker "insHALODirMrk";

	{
		_haloVeh animateDoor [_x,0];
		_haloVeh animate [_x,0];
	} forEach (getMissionConfigValue "insHALODoors");

	{
		if (isPlayer _x) then {
			_x moveOut _haloVeh;
		};
	} forEach (crew _haloVeh);

	_haloVeh lock true;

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
["taskinsParachute", "SUCCEEDED"] call BIS_fnc_taskSetState;
