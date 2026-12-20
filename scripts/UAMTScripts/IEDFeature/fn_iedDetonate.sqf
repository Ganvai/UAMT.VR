//----------------------------------------------------------------
//----------------------------------------------------------------
//
//			IED Detonate
//
// Detonates the charges attached to a unit rigged with
// UAMTied_fnc_iedUnit and deletes the unit afterwards.
//
// Can be called several times for the same unit (e.g. several hits
// in the same frame), only the first call does something.
//
// Has to run on the server (the charges are local there) and in a
// scheduled environment (it uses sleep).
//
// Attributes:
// _unit : <OBJECT> Unit rigged with UAMTied_fnc_iedUnit
//
// [_unit] spawn UAMTied_fnc_iedDetonate;
//
//----------------------------------------------------------------
//----------------------------------------------------------------
params ["_unit"];

if (isNull _unit) exitWith {};
if (_unit getVariable ["iedDetonated",false]) exitWith {};
_unit setVariable ["iedDetonated",true];

private _charges = _unit getVariable ["iedCharges",[]];

{_x setDamage 1} forEach _charges;

sleep 0.5;

{deleteVehicle _x} forEach _charges;
deleteVehicle _unit;
