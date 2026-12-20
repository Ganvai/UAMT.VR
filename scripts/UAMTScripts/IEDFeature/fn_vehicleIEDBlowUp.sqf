//----------------------------------------------------------------
//----------------------------------------------------------------
//
//			Vehicle IED Blow Up
//
// Detonates an IED rigged vehicle.
// Calling it again while the countdown is running does nothing.
//
// From the UAMT Random Vehicle IED Feature.
//
// UAMT exclusive feature. Only works together with several UAMT
// specific dependencies in other files. Not to be used out of
// UAMT context.
//
// Attributes:
// _vehicle : <OBJECT> Vehicle that is getting blown up
// _bombType : <NUMBER> 0 = small, 1 = medium, 2 = large | Default 0
//
//----------------------------------------------------------------
//----------------------------------------------------------------

params ["_vehicle",["_bombType",0]];

if (isNull _vehicle) exitWith {};

// Ignore further calls while the countdown is running
if (_vehicle getVariable ["iedArmed",false]) exitWith {};
_vehicle setVariable ["iedArmed",true];

for "_i" from 1 to 4 do {
	playSound3D ["\a3\sounds_f\sfx\beep_target.wss",_vehicle,false,getPosASL _vehicle,2,1.3,0];
	sleep 0.5;
};
for "_i" from 1 to 5 do {
	playSound3D ["\a3\sounds_f\sfx\beep_target.wss",_vehicle,false,getPosASL _vehicle,2,1.5,0];
	sleep 0.2;
};
for "_i" from 1 to 10 do {
	playSound3D ["\a3\sounds_f\sfx\beep_target.wss",_vehicle,false,getPosASL _vehicle,2,1.7,0];
	sleep 0.1;
};

switch (_bombType) do {
	case 1: { "Bo_Mk82_MI08" createVehicle (getPos _vehicle); };
	case 2: { "Bo_GBU12_LGB_MI10" createVehicle (getPos _vehicle); };
	default {
		private _demo = "DemoCharge_Remote_Ammo" createVehicle (getPos _vehicle);
		_demo setDamage 1;
	};
};

// The IED is gone. setDamage needs the machine where the vehicle is local.
_vehicle setVariable ["iedTrapped",false,true];
[_vehicle,1] remoteExec ["setDamage",_vehicle];
