/*
	Description:
	Replaces the standard terminal and radio items in an item list with the items
	of the loaded mods (cTab, TFAR, ACRE) and removes empty entries and duplicates.

	Parameters:
		_this select 0: items 	(ARRAY) -> Class names of the role items
		_this select 1: role 	(STRING) -> Loadout class (CfgLoadouts)

	Return values:
		ARRAY of class names
*/
params ["_itemArray","_role"];

private _roleConfig = missionConfigFile >> "CfgLoadouts" >> _role;

// cTab
if (isClass (configFile >> "cfgPatches" >> "cTab")) then {
	private _replaceTerminal = [_roleConfig, "terminal", ""] call BIS_fnc_returnConfigEntry;
	_itemArray = _itemArray - [_replaceTerminal];
	_itemArray pushBack ([_roleConfig, "terminalCTab", ""] call BIS_fnc_returnConfigEntry);
};

// TFAR
if (isClass (configFile >> "cfgPatches" >> "task_force_radio")) then {
	private _replaceRadio = [_roleConfig, "radio", ""] call BIS_fnc_returnConfigEntry;
	_itemArray = _itemArray - [_replaceRadio];
	_itemArray pushBack ([_roleConfig, "radioTFAR", ""] call BIS_fnc_returnConfigEntry);
	_itemArray pushBack ([_roleConfig, "longRangeTFAR", ""] call BIS_fnc_returnConfigEntry);
};

// ACRE
if (isClass (configFile >> "cfgPatches" >> "acre_main")) then {
	private _replaceRadio = [_roleConfig, "radio", ""] call BIS_fnc_returnConfigEntry;
	_itemArray = _itemArray - [_replaceRadio];
	_itemArray pushBack ([_roleConfig, "radioACRE", ""] call BIS_fnc_returnConfigEntry);
	_itemArray pushBack ([_roleConfig, "longRangeACRE", ""] call BIS_fnc_returnConfigEntry);
};

_itemArray = flatten _itemArray;
_itemArray = _itemArray arrayIntersect _itemArray;
_itemArray = _itemArray - [""];
_itemArray;
