params ["_heliclass","_heliIndex","_pickupPos1", "_destPos1","_player"];

_heliPassengers = [];

_side = side _player;

_spawnPos = getMarkerPos (getMissionConfigValue "chtSpawn");
_despawnPos = getMarkerPos (getMissionConfigValue "chtDespawn");

_pickUpPos = [];
_max_distance = 20;
while { count _pickUpPos < 1 } do
{
	_pickUpPos = _pickupPos1 findEmptyPosition [10, _max_distance, _heliClass];
	_max_distance = _max_distance + 10;
};

_destPos = [];
_max_distance = 20;
while { count _destPos < 1 } do
{
	_destPos = _destPos1 findEmptyPosition [10, _max_distance, _heliClass];
	_max_distance = _max_distance + 10;
};

_chtNumber = (missionNameSpace getVariable ["chtCount",0]) + 1;
missionNameSpace setVariable ["chtCount",_chtNumber,true];

_chtPickUpMrkName = format ["_USER_DEFINED chtPickUpMrk%1",_chtNumber];
_pickUpPosText = format ["Transport %1 - PickUp LZ",_chtNumber];
_dropOffPosText = format ["Transport %1 - Drop Off LZ",_chtNumber];

createMarker [_chtPickUpMrkName,_pickupPos];
_chtPickUpMrkName setMarkerAlpha 1;
_chtPickUpMrkName setMarkerType "hd_pickup_noShadow";
_chtPickUpMrkName setMarkerText _pickUpPosText;

_chtDropOffMrkName = format ["_USER_DEFINED chtDropOffMrk%1",_chtNumber];
createMarker [_chtDropOffMrkName,_destPos];
_chtDropOffMrkName setMarkerAlpha 1;
_chtDropOffMrkName setMarkerType "hd_end_noShadow";
_chtDropOffMrkName setMarkerText _dropOffPosText;

//Spawn invisible helipads
_pad1 = "Land_HelipadEmpty_F" createVehicle _pickupPos;
_pad2 = "Land_HelipadEmpty_F" createVehicle _destPos;

// Set position for spawn to 100 meter height
_spawnPos set [2,100];

// Get direction to spawn heli
_dir = _spawnPos getDir _pickupPos;

// Spawn the heli
_heliSide = _side;
if (getMissionConfigValue "chtCivil" == "true") then {
	_heliside = civilian;
};

_transVeh = [_spawnPos, _dir, _heliclass, _heliSide] call BIS_fnc_spawnVehicle;

// Get Variables for later use
_heliGrp = _transVeh select 2;
_heliCrew = _transVeh select 1;
_heliVeh = _transVeh select 0;
_crew = count _heliCrew;

// Move Helicopter to the exact location
_heliVeh setPos _spawnPos;

if (getMissionConfigValue "chtDamage" == "false") then {
	_heliVeh allowDamage false;
	{_x allowDamage false;} forEach _heliCrew;
};

// AI Behaviour
{
	_x disableAI "AUTOCOMBAT";
	_x disableAI "AUTOTARGET";
	_x disableAI "TARGET";
	_x disableAI "COVER";
	_x disableAI "SUPPRESSION";
	_x setskill ["Courage",1.0];
}forEach _heliCrew;

_msg = "This is Helo Airtaxi. Pickup location recieved. We are on our way.";
[_msg,"msg_transportConfirm",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

_wp1 = _heliGrp addWaypoint [_pickupPos, 0];
_wp1 setWaypointType "LOAD";
_wp1 setWaypointStatements ["true", "vehicle this land ""GET IN"";"];
_wp1 setWaypointBehaviour "CARELESS";
_wp1 setWaypointCompletionRadius 30;

_timeout = false;
_landed = false;
_destroyed = false;
_tO = time;

waitUntil {sleep  1;

	if ((velocity  _heliVeh select 2) > -0.2 &&	(getPosATL _heliVeh select 2) <  0.5 && canMove _heliVeh) then {
		_landed = true;
	};

	if (time - tO > 300 && _heliVeh distance2D _pickupPos < 100) then {
		_timeout = true;
	};

	if (_heliVeh distance2D _pickupPos < 50)

	if !(canMove _heliVeh) then {
		_destroyed = true;
	};

	_timeout || _landed || _destroyed
};

if (time) then {

};



_msg = "Helo Airtaxi touchdown. Board the chopper. Give the orders when everybody is on board.";
[_msg,"msg_transportPickup",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

_heliVeh setVariable ["_startOrders",false];

[_heliVeh, [
	"<img image='\A3\ui_f\data\map\markers\handdrawn\pickup_CA.paa'/><br/><t>Start Heli</t>",
	"_result = false;private _result = ['Everybody on board? Do you want the Helicopter to start?', 'Give starting order to Helicopter', true, true] call BIS_fnc_guiMessage;if (!_result) exitWith {};(_this select 0) setVariable ['_startOrders',true,true];[_this select 0, _this select 2] remoteExec ['removeAction']",
	"",
	1000,
	true,
	true,
	"",
	"(_target getVariable ['_startOrders',false]) == false && vehicle _this == _target",
	10]] remoteExec ["addAction",0,_heliVeh];

// AI Behaviour
sleep 10;
{
	_x disableAI "MOVE";
}forEach _heliCrew;

_timer = time;

waitUntil {sleep 1; time - _timer > 600 || count (crew _heliVeh) > _crew || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	waitUntil { sleep 1; {isPlayer _x} count (crew _heliVeh) == 0 };
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
	deleteVehicle _pad1;
	deleteVehicle _pad2;
};

if (count (crew _heliVeh) == _crew) then {
	["Helo Airtaxi still waiting at LZ. We can only wait for five more minutes.","msg_transportWaiting",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
};

waitUntil {sleep 1; time - _timer > 900 || count (crew _heliVeh) > _crew || !canMove _heliVeh};

if  (time - _timer > 300  && count (crew _heliVeh) == _crew && canMove _heliVeh) exitWith {

	if (count (crew _heliVeh) == _crew) then {
		["Helo Airtaxi to TOC. Nobody showed up. Transport Helicopter is returning to base.","msg_transportNoShow",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
	};
	
	deleteVehicle _pad1;
	deleteVehicle _pad2;
	// AI Behaviour
	{
		_x enableAI "MOVE";
	}forEach _heliCrew;

	_wp1 = _heliGrp addWaypoint [_despawnPos, 0];
	_wp1 setWaypointType "MOVE";

	WaitUntil {sleep 1; (_despawnPos distance2D _heliVeh < 50) || !canMove _heliVeh};

	deleteVehicleCrew _heliVeh;
	deleteVehicle _heliVeh;

	_heliTempArray = missionNameSpace getVariable "chtHeliArray";
	(_heliTempArray select _heliIndex) set [1,true];

	missionNameSpace setVariable ["chtHeliArray",_heliTempArray,true];
};

if (!canMove _heliVeh) exitWith {
	waitUntil { sleep 1; {isPlayer _x} count (crew _heliVeh) == 0 };
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
	deleteVehicle _pad1;
	deleteVehicle _pad2;
};

waitUntil {sleep 1; _heliVeh getVariable ["_startOrders",false] || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	waitUntil { sleep 1; {isPlayer _x} count (crew _heliVeh) == 0 };
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
	deleteVehicle _pad1;
	deleteVehicle _pad2;
};

// AI Behaviour
{
	_x enableAI "MOVE";
}forEach _heliCrew;

_heliPassengers = crew _heliVeh arrayIntersect allPlayers;
_msg = "All ground personal on board. Get ready for Lift-Off.";
[_msg,"msg_transportLiftOff",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];

_wp1 = _heliGrp addWaypoint [_destPos, 0];
_wp1 setWaypointType "LOAD";
_wp1 setWaypointStatements ["true", "vehicle this land ""GET IN"";"];
_wp1 setWaypointBehaviour "CARELESS";

waitUntil {sleep 1;_destPos distance2D _heliVeh <  20 || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	waitUntil { sleep 1; {isPlayer _x} count (crew _heliVeh) == 0 };
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
	deleteVehicle _pad1;
	deleteVehicle _pad2;
};

waitUntil {sleep 1;(velocity  _heliVeh select 2) > -0.2 &&	(getPosATL _heliVeh select 2) <  0.5 || !canMove  _heliVeh};

if (!canMove _heliVeh) exitWith {
	waitUntil { sleep 1; {isPlayer _x} count (crew _heliVeh) == 0 };
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
	deleteVehicle _pad1;
	deleteVehicle _pad2;
};

_msg = "Touchdown on designated Coordinates. Everybody get out. Good luck out there.";
[_msg,"msg_transportArrival",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];

sleep 10;

// AI Behaviour
{
	_x disableAI "MOVE";
}forEach _heliCrew;

waitUntil {sleep 1; (count (crew _heliVeh) <= _crew) || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	waitUntil { sleep 1; {isPlayer _x} count (crew _heliVeh) == 0 };
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
	deleteVehicle _pad1;
	deleteVehicle _pad2;
};

_msg = "Everybody is out. We are on our way back.";
[_msg,"msg_transportBack",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];

deleteVehicle _pad1;
deleteVehicle _pad2;
// AI Behaviour
{
	_x enableAI "MOVE";
}forEach _heliCrew;

_wp1 = _heliGrp addWaypoint [_despawnPos, 0];
_wp1 setWaypointType "MOVE";

WaitUntil {sleep 1; (_despawnPos distance2D _heliVeh < 100) || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	waitUntil { sleep 1; {isPlayer _x} count (crew _heliVeh) == 0 };
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
	deleteVehicle _pad1;
	deleteVehicle _pad2;
};

deleteVehicleCrew _heliVeh;
deleteVehicle _heliVeh;

_msg = "All personal be advised: Transport helicopter is back at base.";
[_msg,"msg_transportBase",_side,_player,false] remoteExec ["UAMT_fnc_supportMessage",2];

_msg = "Preparing Helicopter for new transport request.";
[_msg,"msg_transportRefuel",_side,_player,false] remoteExec ["UAMT_fnc_supportMessage",2];

_cooldown = getMissionConfigValue "chtCooldown";

sleep _cooldown;

_heliTempArray = missionNameSpace getVariable "chtHeliArray";
(_heliTempArray select _heliIndex) set [1,true];

missionNameSpace setVariable ["chtHeliArray",_heliTempArray,true];

_msg = "All personal be advised: Transport helicopter is fueled up and standing by.";
[_msg,"msg_transportAvailable",_side,_player,false] remoteExec ["UAMT_fnc_supportMessage",2];
