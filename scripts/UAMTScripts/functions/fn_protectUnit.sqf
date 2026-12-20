// Runs on the machine where the unit is local (use via remoteExec).
// Makes the unit invulnerable for a short time and restores the old state afterwards.
params [["_unit",objNull],["_time",3]];

if (isNull _unit || {!local _unit}) exitWith {};

// Already invulnerable (e.g. Zeus or debug): don't touch it
if !(isDamageAllowed _unit) exitWith {};

_unit allowDamage false;
sleep _time;
_unit allowDamage true;
