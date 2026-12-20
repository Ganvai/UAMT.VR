//---------------------------------------------------------------------------------------
//---------------------------------------------------------------------------------------
//
//				IED Function
//
// Rigs Units with an IED that explodes when accessing their inventory or hitting it with bullets
// in the body (so headshots needed to kill them without explosion).
//
// When the unit fires its weapon and an enemy is within 30 m, it runs at the enemy and
// detonates (see UAMTied_fnc_iedRush, uses the ACE suicide bomber for the movement).
//
// Can be called from an init field. It only works on the server and only once per unit.
//
// This will work eve with the random IED Features disabled in config, with one exception:
// Opening an inventory will not detonate the IEDs. Suicide Rush and body hits will still
// trigger the explosion
//
// Attributes:
// _unit : Unit Object the IED will be attached to <OBJECT>
//
// [this] call UAMTied_fnc_iedUnit;
//
//---------------------------------------------------------------------------------------
//---------------------------------------------------------------------------------------

params ["_unit"];

// Init fields run on every machine, rig the unit only once on the server
if (!isServer) exitWith {};
if (_unit getVariable ["iedRigged",false]) exitWith {};
_unit setVariable ["iedRigged",true];

private _iedUnits = missionNameSpace getVariable ["rifUnits",[]];
_iedUnits pushbackUnique _unit;
missionNameSpace setVariable ["rifUnits",_iedUnits,true];

private _expl1 = "DemoCharge_F" createVehicle position _unit;
_expl1 attachTo [_unit, [-0.1, 0.1, 0.15], "Pelvis",true];
_expl1 setVectorDirAndUp [[0.5, 0.5, 0], [-0.5, 0.5, 0]];
private _expl2 = "DemoCharge_F" createVehicle position _unit;
_expl2 attachTo [_unit, [0, 0.15, 0.15], "Pelvis",true];
_expl2 setVectorDirAndUp [[1, 0, 0], [0, 1, 0]];
private _expl3 = "DemoCharge_Remote_Ammo" createVehicle position _unit;
_expl3 attachTo [_unit, [0.1, 0.1, 0.15], "Pelvis",true];
_expl3 setVectorDirAndUp [[0.5, -0.5, 0], [0.5, 0.5, 0]];

// Remember the charges, UAMTied_fnc_iedDetonate detonates and deletes them
_unit setVariable ["iedCharges",[_expl1,_expl2,_expl3]];

private _vestItems = vestItems _unit;
removeVest _unit;
_unit addVest selectRandom ["V_Pocketed_coyote_F","V_Pocketed_olive_F","V_CarrierRigKBT_01_Olive_F"];
{_unit addItemtoVest _x}forEach _vestItems;

// Hit in the body by a player: detonate
_unit addEventHandler ["hit", {
	params ["_unit", "_source", "_damage", "_instigator"];

	if (isPlayer _instigator && {(_unit getHitPointDamage "hitbody") > 0}) then {
		[_unit] spawn UAMTied_fnc_iedDetonate;
	};
}];

// Unit fires its weapon and an enemy is within 30 m: rush
_unit addEventHandler ["Fired", {
	params ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile", "_gunner"];

	// Only on foot
	if (!isNull objectParent _unit) exitWith {};

	private _targets = _unit targets [true, 30];
	if (_targets isNotEqualTo []) then {
		[_unit,_targets select 0] spawn UAMTied_fnc_iedRush;
		_unit removeEventHandler [_thisEvent,_thisEventHandler];
	};
}];
