_currBox = uiNamespace getVariable ["sdpBox",objNull];
_display = findDisplay 99100;

_mags = getMagazineCargo _currBox;
_weapons = getWeaponCargo _currBox;
_backpacks = getBackpackCargo _currBox;
_items = getItemCargo _currBox;

_itemsArr = [[],[]];

if (((_items select 0) select 0) isNotEqualTo []) then {
	(_itemsArr select 0) append (_items select 0);
	(_itemsArr select 1) append (_items select 1);
};

if (((_mags select 0) select 0) isNotEqualTo []) then {
	(_itemsArr select 0) append (_mags select 0);
	(_itemsArr select 1) append (_mags select 1);
};

if (((_weapons select 0) select 0) isNotEqualTo []) then {
	(_itemsArr select 0) append (_weapons select 0);
	(_itemsArr select 1) append (_weapons select 1);
};

if (((_backpacks select 0) select 0) isNotEqualTo []) then {
	(_itemsArr select 0) append (_backpacks select 0);
	(_itemsArr select 1) append (_backpacks select 1);
};

deleteVehicle _currBox;

_display closeDisplay 1;

[_itemsArr] call sdpDialog_fnc_sdpCreateDialog;
