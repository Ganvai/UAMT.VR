//--------------------------------------------------------------------------------------------------------------------------
// Helicopter insertion execution (server only)
// Started by UAMTins_fnc_insDialogHeloControl. Unlocks the helicopters, waits until all players are aboard, sends every helicopter
// along its waypoints to the landing zone, lets the players exit and removes the helicopter afterwards.
// Cancelling is done via insertionCancel (see UAMTins_fnc_insDialogEditCancel).
//
// The pilot messages are sent with UAMT_fnc_quickMsgPlay directly (no message queue) because their timing is important.
//
// PARAMETERS:
// _insHeloArray = ARRAY - One entry per helicopter: [vehicle, name, [waypoint markers]]
// _insHeloDoors = ARRAY - Optional - Door names of the helicopters
// _side = SIDE - Optional - Default: west - Used for the color of the messages
// _introSequence = STRING - Optional - Default: "none" - Path of the intro script, "none" or "" for no intro
// _uamtMsg = STRING - Optional - Default: "true" - "true" if the pilot should talk
// _uamtMsgName = STRING - Not used anymore, kept so the order of the parameters stays the same
// _uamtAudio = BOOL - Optional - Default: false - true to use the custom audio files for the pilot messages
//--------------------------------------------------------------------------------------------------------------------------

if (!isServer) exitWith {};

params ["_insHeloArray",["_insHeloDoors",[]],["_side",west],["_introSequence","none"],["_uamtMsg","true"],["_uamtMsgName","TOC"],["_uamtAudio",false]];

private _insHeloVeh = [];

{
	_insHeloVeh pushBack (_x select 0);
} forEach _insHeloArray;

{
	private _helo = _x;
	// Unlock Helos
	_helo lock false;

	{
		_helo animateDoor [_x,1];
		_helo animate [_x,1];
	} forEach (getMissionConfigValue "insHeloDoors");

} forEach _insHeloVeh;

waitUntil {sleep 1; {vehicle _x in _insHeloVeh} count (call BIS_fnc_listPlayers) == count (call BIS_fnc_listPlayers) || missionNameSpace getVariable ["insertionCancel",false]};

// Close helicopter doors
{
	private _helo = _x;
	{
		_helo animateDoor [_x,0];
		_helo animate [_x,0];
	} forEach (getMissionConfigValue "insHeloDoors");
} forEach _insHeloVeh;

if (missionNameSpace getVariable ["insertionCancel",false]) exitWith {missionNameSpace setVariable ["insExecuteCancelled",true,true]};

if (_uamtMsg == "true") then {
	private _sound = ["Radio","msg_heloLift"] select _uamtAudio;
	["Lift Off, Gentlemen. Fasten your seatbelts.","Pilot",_sound,_side] remoteExec ["UAMT_fnc_quickMsgPlay"];
};

{
	[_x,_uamtMsg,_uamtAudio,_side] spawn {
		params ["_heloEntry","_uamtMsg","_uamtAudio","_side"];

		// Extract Variables from the entry of this helicopter
		private _helo = _heloEntry select 0;
		private _heloWPs = _heloEntry select 2;
		private _startPos = getPos _helo;

		// No waypoints set: this helicopter will not fly anywhere
		if (count _heloWPs < 1) exitWith {
			sleep 30;
			deleteVehicleCrew _helo;
			deleteVehicle _helo;
		};

		// Get the LZ position
		private _lzIndex = (count _heloWPs) - 1;
		private _tempDestPos = getMarkerPos (_heloWPs select _lzIndex);

		private _destPos = [];
		private _max_distance = 30;
		private _heliClass = typeOf _helo;
		while { count _destPos < 1 } do
		{
			_destPos = _tempDestPos findEmptyPosition [20, _max_distance, _heliClass];
			_max_distance = _max_distance + 20;
		};

		// Organise Group
		private _grpHelo = group _helo;
		_grpHelo setBehaviour "CARELESS";

		// Set Landingpad on LZ position
		private _lzPad = "Land_HelipadEmpty_F" createVehicle [0,0,0];
		_lzPad setPosASL _destPos;

		// Give helicopter fuel
		[_helo,1] remoteExec ["setFuel",_helo];

		// If there are multiple Waypoints, fly through them
		{
			private _wpPos = getMarkerPos _x;
			private _wp = _grpHelo addWaypoint [_wpPos , -1];

			if (_forEachIndex == _lzIndex) then {
				_wp setWaypointType "LOAD";
				_wp setWaypointStatements ["true", "vehicle this land ""GET IN"";"];
				_wp setWaypointBehaviour "careless";
			}
			else {
				_wp setWaypointType "MOVE";
				_wp setWaypointBehaviour "careless";
			};

		} forEach _heloWPs;

		waitUntil {sleep 1; _helo distance2D _destPos < 100 || !alive _helo};

		if (!alive _helo) exitWith {deleteVehicle _lzPad};

		if (_uamtMsg == "true") then {
			private _sound = ["Radio","msg_heloLZ"] select _uamtAudio;
			["We're closing in on the LZ. Get ready!","Pilot",_sound,side _grpHelo] remoteExec ["UAMT_fnc_quickMsgPlay",crew _helo arrayIntersect allPlayers];
		};

		waitUntil {sleep 0.1; ((velocity _helo select 2) > -0.2 && (getPosATL _helo select 2) < 1) || !alive _helo};

		if (!alive _helo) exitWith {deleteVehicle _lzPad};

		if (_uamtMsg == "true") then {
			private _sound = ["Radio","msg_heloTouchdown"] select _uamtAudio;
			["Touchdown. Get out, Gentlemen. Good luck out there!","Pilot",_sound,side _grpHelo] remoteExec ["UAMT_fnc_quickMsgPlay",crew _helo arrayIntersect allPlayers];
		};

		{
			_helo animateDoor [_x,1];
			_helo animate [_x,1];
		} forEach (getMissionConfigValue "insHeloDoors");

		waitUntil {sleep 1; (crew _helo) findIf {isPlayer _x} == -1};

		{
			_helo animateDoor [_x,0];
			_helo animate [_x,0];
		} forEach (getMissionConfigValue "insHeloDoors");

		private _wp2 = _grpHelo addWaypoint [_startPos, 10];
		_wp2 setWaypointType "MOVE";
		_wp2 setWaypointStatements ["true", ""];
		_wp2 setWaypointBehaviour "careless";

		waitUntil {sleep 1; _helo distance2D _startPos < 100 || !alive _helo};

		deleteVehicle _lzPad;

		if (!alive _helo) exitWith {};

		deleteVehicleCrew _helo;
		deleteVehicle _helo;
	};

	sleep 3;
} forEach _insHeloArray;

sleep 3;

if (_introSequence != "none" && _introSequence != "") then {
	_introSequence remoteExec ["execVM",[0, -2] select isDedicated];
};
