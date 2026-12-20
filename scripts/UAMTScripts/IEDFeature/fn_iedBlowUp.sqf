//----------------------------------------------------------------
//----------------------------------------------------------------
//
//			IED Blow Up
//
// Blows up an IED on a unit. Is triggered by an EventHandler
// (inventory opened, see initPlayerLocal.sqf).
// Plays a beeping sound before it blows up.
// The unit gets deleted after the IED exploded.
//
// Calling it again while the countdown is running does nothing.
//
// UAMT exclusive feature. Only works together with several UAMT
// specific dependencies in other files. Not to be used out of
// UAMT context.
//
// Attributes:
// _vehicle : <OBJECT> Unit (or its corpse container) that is getting blown up
//
// Call:
// [_unit] remoteExec ["UAMTied_fnc_iedBlowUp",2];
//
//----------------------------------------------------------------
//----------------------------------------------------------------
params ["_vehicle"];

private _unit = objNull;
if (_vehicle isKindOf "CAManBase") then {
	_unit = _vehicle;
}
else {
	_unit = getCorpse _vehicle;
};

if (isNull _unit) exitWith {};

// Ignore further calls while the countdown is running
if (_unit getVariable ["iedArmed",false]) exitWith {};
_unit setVariable ["iedArmed",true];

// Playing Beeping Sounds for 4 seconds until Unit explodes
for "_i" from 1 to 4 do {
	playSound3D ["\a3\sounds_f\sfx\beep_target.wss",_unit,false,getPosASL _unit,2,1.3,0];
	sleep 0.5;
};
for "_i" from 1 to 5 do {
	playSound3D ["\a3\sounds_f\sfx\beep_target.wss",_unit,false,getPosASL _unit,2,1.5,0];
	sleep 0.2;
};
for "_i" from 1 to 10 do {
	playSound3D ["\a3\sounds_f\sfx\beep_target.wss",_unit,false,getPosASL _unit,2,1.7,0];
	sleep 0.1;
};

[_unit] call UAMTied_fnc_iedDetonate;
