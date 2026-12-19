params ["_heliclass","_heliIndex","_pickupPos1", "_destPos1","_player"];

// Check and reserve the Helicopter in one unscheduled step, so two calls cannot both succeed
private _reserved = false;

isNil {
	private _heliArray = missionNameSpace getVariable ["chtHeliArray",[]];
	private _entry = _heliArray param [_heliIndex,[]];

	if (_entry param [1,false]) then {
		(_heliArray select _heliIndex) set [1,false];
		missionNameSpace setVariable ["chtHeliArray",_heliArray,true];
		_reserved = true;
	};
};

if (!_reserved) exitWith {
	["The Helicopter you wanted to call is currently in use. Coordinate with your group and call another one.", "Error"] remoteExec ["BIS_fnc_guiMessage",_player];
};

// Declaring Variables
private _landingReturn = "";
private _heliPassengers = [];
private _side = side _player;

private _spawnPos = getMarkerPos (getMissionConfigValue "chtSpawn");
private _despawnPos = getMarkerPos (getMissionConfigValue "chtDespawn");

private _pickUpPos = [];
private _destPos = [];
private _max_distance = 20;

// Find a safe position for the helicopter to land at pickup
while { count _pickUpPos < 1 } do
{
	if (_max_distance > 100) exitWith {_pickUpPos = _pickupPos1};
	_pickUpPos = _pickupPos1 findEmptyPosition [10, _max_distance, _heliClass];
	_max_distance = _max_distance + 10;
};

_max_distance = 20;

// Find a safe position for the helicopter to land at destination
while { count _destPos < 1 } do
{
	if (_max_distance > 100) exitWith {_destPos = _destPos1};
	_destPos = _destPos1 findEmptyPosition [10, _max_distance, _heliClass];
	_max_distance = _max_distance + 10;
};

// Uptick the Counter for CHT Calls
private _chtNumber = (missionNameSpace getVariable ["chtCount",0]) + 1;
missionNameSpace setVariable ["chtCount",_chtNumber,true];

// Set markers
private _chtPickUpMrkName = format ["_USER_DEFINED chtPickUpMrk%1",_chtNumber];
private _pickUpPosText = format ["Transport %1 - PickUp LZ",_chtNumber];
private _dropOffPosText = format ["Transport %1 - Drop Off LZ",_chtNumber];

createMarker [_chtPickUpMrkName,_pickupPos];
_chtPickUpMrkName setMarkerAlpha 1;
_chtPickUpMrkName setMarkerType "hd_pickup_noShadow";
_chtPickUpMrkName setMarkerText _pickUpPosText;

_chtDropOffMrkName = format ["_USER_DEFINED chtDropOffMrk%1",_chtNumber];
createMarker [_chtDropOffMrkName,_destPos];
_chtDropOffMrkName setMarkerAlpha 1;
_chtDropOffMrkName setMarkerType "hd_end_noShadow";
_chtDropOffMrkName setMarkerText _dropOffPosText;

// Set position for spawn to 100 meter height
_spawnPos set [2,100];

// Get direction to spawn heli
private _dir = _spawnPos getDir _pickupPos;

// Spawn the heli
_heliSide = _side;
if (getMissionConfigValue "chtCivil" == "true") then {
	_heliside = civilian;
};

_transVeh = [_spawnPos, _dir, _heliclass, _heliSide] call BIS_fnc_spawnVehicle;

// Get Variables for later use
private _heliGrp = _transVeh select 2;
private _heliCrew = _transVeh select 1;
private _heliVeh = _transVeh select 0;
private _crew = count _heliCrew;

// Move Helicopter to the exact location
_heliVeh setPos _spawnPos;

// CHeck if Helicopters should be invincible
if (getMissionConfigValue "chtDamage" == "false") then {
	_heliVeh allowDamage false;
	{_x allowDamage false;} forEach _heliCrew;
};

// First Message
_msg = "This is Helo Airtaxi. Pickup location recieved. We are on our way.";
[_msg,"msg_transportConfirm",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

// Call Landing function
_landingReturn = [_heliVeh,_heliGrp,_pickUpPos] call UAMT_fnc_heliLanding;

// Wait till helicopter landed
waitUntil {sleep 1; _landingReturn != ""};

// Check Helicopter Destroyed
if (_landingReturn isEqualTo "destroyed") exitWith {
	[_heliVeh,_heliIndex,_side,_player] call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
};

// Disable AI so they can't move away for any reason
{
	[_x,"MOVE"]remoteExec ["disableAI",_x];
}forEach _heliCrew;

// Set the Velocity of the Helicopter so it stays on the ground
_heliVeh setVelocity [0,0,-0.05];

// Touchdown Message
_msg = "Helo Airtaxi touchdown. Board the chopper. Give the orders when everybody is on board.";
[_msg,"msg_transportPickup",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

// Prepare Add Action variable
_heliVeh setVariable ["_startOrders",false];

// Write Add Action to helicopter
[_heliVeh, [
	"<img image='\A3\ui_f\data\map\markers\handdrawn\pickup_CA.paa'/><br/><t>Start Heli</t>",
	"_result = false;private _result = ['Everybody on board? Do you want the Helicopter to start?', 'Give starting order to Helicopter', true, true] call BIS_fnc_guiMessage;if (!_result) exitWith {};(_this select 0) setVariable ['_startOrders',true,true];[_this select 0, _this select 2] remoteExec ['removeAction']",
	"",
	1000,
	true,
	true,
	"",
	"!(_target getVariable ['_startOrders',false]) && vehicle _this == _target",
	10]] remoteExec ["addAction",0,_heliVeh];

// Set timeout Variable
private _timer = time;

// Wait until timeout
waitUntil {sleep 1; time - _timer > 600 || count (crew _heliVeh) > _crew || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
};

if (count (crew _heliVeh) == _crew) then {
	["Helo Airtaxi still waiting at LZ. We can only wait for five more minutes.","msg_transportWaiting",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
};

//More timeout waiting
waitUntil {sleep 1; time - _timer > 900 || count (crew _heliVeh) > _crew || !canMove _heliVeh};

// When the timeout is arrived and there still is no player in the Helicopter
if  (time - _timer > 300  && count (crew _heliVeh) == _crew && canMove _heliVeh) exitWith {
	if (count (crew _heliVeh) == _crew) then {
			["Helo Airtaxi to TOC. Nobody showed up. Transport Helicopter is returning to base.","msg_transportNoShow",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

		{
			[_x,"MOVE"] remoteExec ["enableAI",_x];
		}forEach _heliCrew;

		_wp1 = _heliGrp addWaypoint [_despawnPos, 0];
		_wp1 setWaypointType "MOVE";

		deleteMarker _chtPickUpMrkName;
		deleteMarker _chtDropOffMrkName;

		WaitUntil {sleep 1; (_despawnPos distance2D _heliVeh < 50) || !canMove _heliVeh};

		deleteVehicleCrew _heliVeh;
		deleteVehicle _heliVeh;

		_heliTempArray = missionNameSpace getVariable "chtHeliArray";
		(_heliTempArray select _heliIndex) set [1,true];

		missionNameSpace setVariable ["chtHeliArray",_heliTempArray,true];
	};
};

if (!canMove _heliVeh) exitWith {
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
};

waitUntil {sleep 1; _heliVeh getVariable ["_startOrders",false] || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
};

_heliPassengers = crew _heliVeh arrayIntersect allPlayers;

_msg = "All ground personal on board. Get ready for Lift-Off.";
[_msg,"msg_transportLiftOff",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];

{
	[_x,"MOVE"] remoteExec ["enableAI",_x];
}forEach _heliCrew;

_landingReturn = "";
_landingReturn = [_heliVeh,_heliGrp,_destPos] call UAMT_fnc_heliLanding;

waitUntil {sleep 1; _landingReturn != ""};

if (_landingReturn isEqualTo "destroyed") exitWith {
	[_heliVeh,_heliIndex,_side,_player] call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
};

{
	[_x,"MOVE"] remoteExec ["disableAI",_x];
}forEach _heliCrew;

_heliVeh setVelocity [0,0,-0.05];

_msg = "Touchdown on designated Coordinates. Everybody get out. Good luck out there.";
[_msg,"msg_transportArrival",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];

sleep 5;

waitUntil {sleep 1; (count (crew _heliVeh) <= _crew) || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
};

_msg = "Everybody is out. We are on our way back.";
[_msg,"msg_transportBack",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];

{
	[_x,"MOVE"] remoteExec ["enableAI",_x];
}forEach _heliCrew;

_wp1 = _heliGrp addWaypoint [_despawnPos, 0];
_wp1 setWaypointType "MOVE";

WaitUntil {sleep 1; (_despawnPos distance2D _heliVeh < 100) || !canMove _heliVeh};

if (!canMove _heliVeh) exitWith {
	[_heliVeh,_heliIndex,_side,_player]call chtDialog_fnc_chtDestroyed;
	deleteMarker _chtPickUpMrkName;
	deleteMarker _chtDropOffMrkName;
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
