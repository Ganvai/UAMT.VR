//----------------------------------------------------------------
//----------------------------------------------------------------
//
//				Get Item Mass
//
// UAMT exclusive feature. Only works together with several UAMT
// specific dependencies in other files. Not to be used out of
// UAMT context.
//
// Searches the Arma configs for the class and returns the mass of
// the item. Used for UAMT Supply Points.
// The mass is given in Arma mass units (not in kg).
//
// Attributes:
// _itemClass : <STRING> Classname of the item (magazine, weapon,
//              uniform, vest, helmet, attachment, backpack, glasses...)
//
// Return:
// _mass : <NUMBER> Mass of the given item, -1 if nothing was found
//
// Call:
// ["B_Kitbag_mcamo"] call UAMT_fnc_getItemMass;
//
//----------------------------------------------------------------
//----------------------------------------------------------------

params [["_itemClass","",[""]]];

// Wrong type or empty name: return -1 without an error message (params with a type list would print one)
if (!(_itemClass isEqualType "") || {_itemClass isEqualTo ""}) exitWith {-1};

// Config paths in which the mass of an item can be stored
private _paths = [
	configFile >> "CfgMagazines" >> _itemClass,
	configFile >> "CfgWeapons" >> _itemClass >> "ItemInfo",
	configFile >> "CfgWeapons" >> _itemClass >> "WeaponSlotsInfo",
	configFile >> "CfgVehicles" >> _itemClass,
	configFile >> "CfgGlasses" >> _itemClass
];

private _mass = -1;

{
	private _value = getNumber (_x >> "mass");
	if (_value > 0) exitWith {_mass = _value};
} forEach _paths;

_mass
