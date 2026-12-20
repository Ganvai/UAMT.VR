//---------------------------------------------------------------------------------------
//---------------------------------------------------------------------------------------
//
//				Vehicle IED Function
//
// Rigs Vehicles with an IED that explodes when opening the cargo or getting in.
//
// When one of this happens, the players will hear a beeping sound and after 4 seconds, the
// vehicle will explode.
//
// Also, for EODs, a Hold Action is added to inspect the Vehicle and if it is rigged,
// to defuse it.
//
// Can be called from an init field. It only works on the server and only once per vehicle.
//
// Attributes:
// _vehicle : Vehicle Object the IED will be attached to <OBJECT>
// _bombType : Defining size of Explosion. 0 = small, 1 = med, 2 = large | Default 0 <NUMBER>
//             3 = no IED. The vehicle only gets the EOD actions (used by the random feature
//             so EODs can't tell which vehicles are rigged).
//
// [this,0] call UAMTied_fnc_vehicleIED;
//
// Is compatible with the random IED Feature but it will also work with the random IED Features
// disabled.
//---------------------------------------------------------------------------------------
//---------------------------------------------------------------------------------------
params ["_vehicle",["_bombType",0]];

// Init fields run on every machine, rig the vehicle only once on the server
if (!isServer) exitWith {};
if (_vehicle getVariable ["iedSetup",false]) exitWith {};
_vehicle setVariable ["iedSetup",true];

// Remember if the vehicle is rigged and how big the explosion is
_vehicle setVariable ["iedTrapped",_bombType < 3,true];
_vehicle setVariable ["iedBombType",_bombType,true];
_vehicle setVariable ["iedChecked",false,true];

// Add Option for EODs to search for IED
[
	_vehicle,
	"check for IED",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"_this distance _target < 7 && ([_this] call ace_common_fnc_isEOD) && !(_target getVariable ['iedChecked',false])",
	"_caller distance _target < 7",
	{},
	{},
	{
		params ["_target"];

		_target setVariable ["iedChecked",true,true];

		if (_target getVariable ["iedTrapped",false]) then {
			titleText ["<t color='#ff0000' size='2' font='RobotoCondensed' shadow = '2' >The vehicle is rigged with an IED</t>", "PLAIN", 1, true, true];
		}
		else {
			titleText ["<t color='#ffffff' size='2' font='RobotoCondensed' shadow = '2' >No IED found. Vehicle is clean.</t>", "PLAIN", 1, true, true];
		};
	},
	{},
	[],
	1,
	1000,
	false,
	false
] remoteExec ["BIS_fnc_holdActionAdd", 0, format ["iedCheck_%1",netId _vehicle]];

// Add Option for EODs to defuse the IED (only visible after the vehicle was checked and is rigged)
[
	_vehicle,
	"defuse IED",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"_this distance _target < 7 && ([_this] call ace_common_fnc_isEOD) && (_target getVariable ['iedChecked',false]) && (_target getVariable ['iedTrapped',false])",
	"_caller distance _target < 7",
	{},
	{},
	{
		params ["_target"];

		_target setVariable ["iedTrapped",false,true];

		titleText ["<t color='#ffffff' size='2' font='RobotoCondensed' shadow = '2' >IED Defused. Vehicle is clean.</t>", "PLAIN", 1, true, true];
	},
	{},
	[],
	1,
	1000,
	false,
	false
] remoteExec ["BIS_fnc_holdActionAdd", 0, format ["iedDefuse_%1",netId _vehicle]];

// A player getting in sets off the IED (this handler runs on the server)
_vehicle addEventHandler ["GetIn", {
	params ["_vehicle", "_role", "_unit", "_turret"];

	if (isPlayer _unit && {_vehicle getVariable ["iedTrapped",false]}) then {
		[_vehicle,_vehicle getVariable ["iedBombType",0]] spawn UAMTied_fnc_vehicleIEDBlowUp;
	};
}];
