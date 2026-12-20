//----------------------------------------------------------------
//----------------------------------------------------------------
//
//			IED Rush
//
// Makes a rigged unit run at the enemy and detonate its charges
// when close enough.
//
// Movement and target selection are done by the ACE suicide bomber
// (ace_zeus_fnc_moduleSuicideBomber with auto seek). It is set up
// with a practically zero activation radius, so ACE never explodes
// the unit itself. The detonation is done here with the charges
// attached to the unit, so it is the same explosion as for all other
// IED triggers (hit in the body, inventory opened).
//
// Attributes:
// _unit   : <OBJECT> Unit rigged with UAMTied_fnc_iedUnit
// _target : <OBJECT> Enemy that triggered the rush
//
// [_unit,_target] spawn UAMTied_fnc_iedRush;
//
//----------------------------------------------------------------
//----------------------------------------------------------------
params ["_unit","_target"];

if (isNil "ace_zeus_fnc_moduleSuicideBomber") exitWith {
	diag_log "UAMT iedRush: ace_zeus_fnc_moduleSuicideBomber not found. Is ACE Zeus loaded?";
};

// Distance to the enemy at which the charges are detonated
private _triggerDistance = 12;

private _enemySide = side _target;

// Own group: ACE sets behaviour and combat mode for the whole group of the unit
private _rushGroup = createGroup [side _unit,true];
[_unit] joinSilent _rushGroup;

playSound3D ["A3\Dubbing_Radio_F\data\PER\Male01PER\RadioProtocolPER\Combat\200_CombatShouts\EndangeredE_2.ogg",_unit,false,getPosASL _unit,3];

// ACE: [unit, activation side, activation radius, explosion size, auto seek]
// Radius 0.01 m: ACE never detonates by itself, it only seeks and moves.
[_unit,_enemySide,0.01,0,true] call ace_zeus_fnc_moduleSuicideBomber;

// Wait until the unit is dead or an enemy is close enough (and the unit is awake)
waitUntil {
	sleep 0.5;
	!alive _unit || {
		([_unit] call ace_common_fnc_isAwake) &&
		{(_unit nearEntities [["CAManBase","LandVehicle"],_triggerDistance]) findIf {side _x == _enemySide && {alive _x}} > -1}
	}
};

// Killed on the way (e.g. headshot): no explosion
if (!alive _unit) exitWith {};

playSound3D ["A3\Dubbing_Radio_F\data\PER\Male01PER\RadioProtocolPER\Combat\200_CombatShouts\CombatGenericE_4.ogg",_unit,false,getPosASL _unit,3];
sleep 1;

[_unit] call UAMTied_fnc_iedDetonate;
