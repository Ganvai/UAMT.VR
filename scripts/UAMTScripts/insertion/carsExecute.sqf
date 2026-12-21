//--------------------------------------------------------------------------------------------------------------------------
// Ground vehicle insertion: unlocks the vehicles, waits until all players are aboard and starts the mission.
// Runs on the server only. Cancelling is done via insertionCancel (see UAMTins_fnc_insDialogEditCancel).
//--------------------------------------------------------------------------------------------------------------------------

if (!isServer) exitWith {};

params [["_side",west]];

// Atomic check so two players confirming at the same time can not start the insertion twice
private _free = false;
isNil {
	if (missionNameSpace getVariable ["insertionActual",""] == "") then {
		missionNameSpace setVariable ["insertionActual","GroundVehicles",true];
		_free = true;
	};
};
if (!_free) exitWith {};

private _customAudio = (getMissionConfigValue "insCustomAudio" == "true");

private _insCarVeh = [];
{
	_insCarVeh pushBack (missionNameSpace getVariable [_x,objNull]);
} forEach (getMissionConfigValue "insCarVeh");

private _carMarkers = [];

private _title = "Get into Vehicles";
private _description = "Get into the vehicles to start the mission. Once all Players are in the vehicles, the vehicles will be fuelled up and the mission will start.";
private _waypoint = "";

[true, "task00boardVehicle", [_description, _title, _waypoint], _insCarVeh select 0, true] call BIS_fnc_taskCreate;

private _sound = ["Radio","msg_carsReady"] select _customAudio;
["Vehicles are fueled up and ready to go.",getMissionConfigValue "supportControlName",_sound,_side] call UAMT_fnc_quickMsg;

for "_i" from 0 to ((count _insCarVeh) - 1) do {
	private _markerName = format ["Insertion Car %1",(_i + 1)];
	private _tempMarker = createMarker [_markerName, _insCarVeh select _i];
	_tempMarker setMarkerType "hd_dot";
	_tempMarker setMarkerText _markerName;

	_carMarkers pushBack _markerName;
};

{
	_x lock false;
	[_x,1] remoteExec ["setFuel",_x];
} forEach _insCarVeh;

waitUntil {sleep 1; {vehicle _x in _insCarVeh} count (call BIS_fnc_listPlayers) == count (call BIS_fnc_listPlayers) || missionNameSpace getVariable ["insertionCancel",false]};

{
	deleteMarker _x;
} forEach _carMarkers;

if (missionNameSpace getVariable ["insertionCancel",false]) exitWith {
	["task00boardVehicle",true,true] call BIS_fnc_deleteTask;

	{
		private _veh = _x;
		{
			if (isPlayer _x) then {
				_x moveOut _veh;
			};
		} forEach (crew _veh);

		_veh lock true;
		[_veh,0] remoteExec ["setFuel",_veh];
	} forEach _insCarVeh;

	[["<t color='#ff0000' size='2' font='RobotoCondensed' shadow = '2' >Ground Vehicle Insertion was cancelled!</t>", "PLAIN", 0.6, true, true]] remoteExec ["titleText"];

	// EditCancel waits for both flags and resets insertionCancel/insertionActual and the flags itself
	missionNameSpace setVariable ["insExecuteCancelled",true,true];
	missionNameSpace setVariable ["insControlCancelled",true,true];
};

missionNameSpace setVariable ["insBoarded",true,true];
missionNameSpace setVariable ["missionStarted",true,true];

["task00boardVehicle", "SUCCEEDED"] call BIS_fnc_taskSetState;
["taskInsPrep", "SUCCEEDED"] call BIS_fnc_taskSetState;
["taskInsPrepLoadouts", "SUCCEEDED"] call BIS_fnc_taskSetState;
["taskInsPrepMethod", "SUCCEEDED"] call BIS_fnc_taskSetState;
["taskInsPrepTime", "SUCCEEDED"] call BIS_fnc_taskSetState;

if (getMissionConfigValue "insIntro" == "true") then {
	private _intro = [
		getMissionConfigValue "introM",
		getMissionConfigValue "backgroundM",
		getMissionConfigValue "missionM",
		getMissionConfigValue "titleHeader",
		getMissionConfigValue "title",
		getMissionConfigValue "tickerCountry",
		getMissionConfigValue "tickerLocation"
	];

	[_intro,"scripts\UAMTScripts\insertion\insIntroCars.sqf"] remoteExec ["execVM",[0, -2] select isDedicated];
};
