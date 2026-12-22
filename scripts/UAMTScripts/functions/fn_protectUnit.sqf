//----------------------------------------------------------------
//----------------------------------------------------------------
//
//			Protect Unit
//
// Makes a unit invulnerable for a short time and sets the damage
// back to allowed afterwards. Used by the Teleport feature so the
// teleporting player and the target do not get hurt by the
// position change.
//
// Has to run where the unit is local, so use it via remoteExec
// with the unit as target. It waits, so it has to run scheduled
// (remoteExec and spawn do that, remoteExecCall does not).
//
// Attributes:
// _unit : <OBJECT> Unit that is protected
// _time : <NUMBER> Default 3 - Seconds the unit is invulnerable
//
// Call:
// [_unit,3] remoteExec ["UAMT_fnc_protectUnit",_unit];
//
//----------------------------------------------------------------
//----------------------------------------------------------------
params [["_unit",objNull,[objNull]],["_time",3,[0]]];

if (isNull _unit || {!local _unit}) exitWith {};

// Already invulnerable (e.g. Zeus or debug): don't touch it
if !(isDamageAllowed _unit) exitWith {};

_unit allowDamage false;
sleep _time;

// The unit can be deleted while waiting (e.g. disconnect), allowDamage does nothing then
if (!isNull _unit) then {
	_unit allowDamage true;
};
