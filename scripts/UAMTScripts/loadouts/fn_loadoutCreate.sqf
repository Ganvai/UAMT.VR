/*	
	by SmartGun
		
 	Description:	
	get values from CfgFactionEquipment + CfgLoadouts, create Loadout-Array and return it
	
 	Parameters:
		_this select 0: unitLoadout	(STRING) -> Name of Loadout; -> "loadout" variable in player init = Loadout Class in CfgLoadouts		
		
	Return values:
		loadout (ARRAY) -> Format is unitLoadoutArray -> https://community.bistudio.com/wiki/Unit_Loadout_Array	
	
	example:
	_loadoutArray = ["rifleman"] call UAMTlo_fnc_loadoutCreate;
	
*/
params ["_unitLoadOut"]; // DefaultLoadout

// no config for this Role -> use defaultLoadout 
if (!(isClass(missionConfigFile >> "CfgLoadouts" >> _unitLoadOut))) then {
	systemchat format ["Missing Loadout Config for Role: %1 !",_unitLoadOut];
	_unitLoadOut = "DefaultLoadout";	
};

// create inventory-containers
private _uniformArr = [];
private _vestArr 	= [];
private _packArr 	= [];

// inventory item-arrays
private _itemsUniform 	= [];
private _itemsVest 		= [];
private _itemsPack 		= [];

// Array -> item will be selected by random
private _helmet 	= selectRandom ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "helmet", [""]] call BIS_fnc_returnConfigEntry);
private _facewear 	= selectRandom ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "facewear", [""]] call BIS_fnc_returnConfigEntry);
private _uniform 	= selectRandom ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "uniforms", [""]] call BIS_fnc_returnConfigEntry);
private _vest 		= selectRandom ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "vests", [""]] call BIS_fnc_returnConfigEntry);
private _pack		= selectRandom ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "backpack", [""]] call BIS_fnc_returnConfigEntry);

//  Array in format weapon-Array
// [classname, suppressor, pointer, optics, muzzle 1's magazine and ammunition, muzzle 2's magazine and ammunition, bipod]
private _primary = 	[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "primary", []] call BIS_fnc_returnConfigEntry;
private _handgun = 	[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "handgun", []] call BIS_fnc_returnConfigEntry;
private _secondary = [missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "secondary", []] call BIS_fnc_returnConfigEntry;

// default slotted items 
private _map = 		[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "map", ""] call BIS_fnc_returnConfigEntry;
private _gps = 		[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "terminal", ""] call BIS_fnc_returnConfigEntry;
private _radio = 	[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "radio", ""] call BIS_fnc_returnConfigEntry;
private _compass = 	[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "compass", ""] call BIS_fnc_returnConfigEntry;
private _watch = 	[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "watch", ""] call BIS_fnc_returnConfigEntry;
private _nvgs = 	[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "nvgs", ""] call BIS_fnc_returnConfigEntry;
private _binocs = 	[missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "binocs", ""] call BIS_fnc_returnConfigEntry;

// handle uniform-container
if (_uniform isEqualType "") then {
	if (_uniform != "") then {
		_itemsUniform = [_unitLoadOut,"itemsUniform",[]] call UAMTlo_fnc_loadoutGetValue;
		_itemsUniform append ( [_unitLoadOut,"itemsUniformRS",[]] call UAMTlo_fnc_loadoutGetValue );
		_uniformArr = [_uniform, _itemsUniform];
	};
};

// handle vest-container
if (_vest isEqualType "") then {
	if (_vest != "") then {
		_itemsVest = [_unitLoadOut,"itemsVest",[]] call UAMTlo_fnc_loadoutGetValue;
		_itemsVest append ( [_unitLoadOut,"itemsVestRS",[]] call UAMTlo_fnc_loadoutGetValue );
		_vestArr = [_vest, _itemsVest];
	};
};

// Handle Backpacks and Longrange Items
// TFAR -> replace existing backpack with radio-backpack
if (isClass(configFile >> "cfgPatches" >> "task_force_radio")) then {
	private _tfarBackpack = ([missionConfigFile >> "CfgLoadouts"  >> _unitLoadOut, "longRangeTFAR", ""] call BIS_fnc_returnConfigEntry);

	if (_tfarBackpack != "") then {
		_pack = _tfarBackpack;
	};
};

// Check if there is a backpack
if (_pack != "") then {
	// Get the items for the backpack from the according config entries
	_itemsPack append ([_unitLoadOut,"itemsBackPack",[]] call UAMTlo_fnc_loadoutGetValue);
	_itemsPack append ([_unitLoadOut,"itemsBackPackRS",[]] call UAMTlo_fnc_loadoutGetValue);

	// If ACRE is loaded the ACRE longrange is added to the backpack items array
	if (isClass(configFile >> "cfgPatches" >> "acre_main")) then {
		private _acreLongRange = [missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "longRangeACRE", ""] call BIS_fnc_returnConfigEntry;
		if (_acreLongRange != "") then {
			_itemsPack pushBack [_acreLongRange, 1];
		};
	};

	_packArr = [_pack, _itemsPack];
};

// Check if cTab mod is loaded
if ( (isClass(configFile >> "cfgPatches" >> "cTab")) ) then {
	_gps = ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "terminalCTab", ""] call BIS_fnc_returnConfigEntry);
};

// handle SR radios
if (isClass(configFile >> "cfgPatches" >> "task_force_radio")) then {
	_radio = ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "radioTFAR", ""] call BIS_fnc_returnConfigEntry);
};

if (isClass(configFile >> "cfgPatches" >> "acre_main")) then {
	_radio = ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, "radioACRE", ""] call BIS_fnc_returnConfigEntry);
};


// https://community.bistudio.com/wiki/Unit_Loadout_Array
private _newLoadout = [[
	_primary,
	_secondary,
	_handgun,
	_uniformArr,
	_vestArr,
	_packArr,
	_helmet, _facewear, [_binocs, "", "", "", [], [], ""],
	[_map, _gps, _radio, _compass, _watch, _nvgs]
],true];



//------------------------------------------------------------------
// debug stuff below this line -> Left for when needed in Testing
//------------------------------------------------------------------

//copytoclipboard str _personal;
//systemchat str _ars;
/*
player addAction ["Open Arsenal", {
	_unitLoadOut = player getVariable ["UAMT_unitLoadout", "DefaultLoadout"]; 
	[player, (missionNamespace getVariable format ["UAMT_%1ArsenalArray",_unitLoadOut]), false] call ace_arsenal_fnc_addVirtualItems;
	[player, player, false] call ace_arsenal_fnc_openBox;
}];
*/
_newLoadout;
