disableSerialization;
// Gathers all Items available in Loadouts and saves them in a special Array

//["_itemClass","_itemName","_itemImage","_itemSpecificType","_itemRolesArray"];

_allRoles = [missionConfigFile >> "CfgRoles" >> "roles"] call BIS_fnc_returnConfigEntry;
_tempItemArr = [];
_itemHM = createHashMap;

// Collect all CfgFactionequipment classes as replacer
private _cfgNames = [];
private _configArr = configProperties [missionConfigFile >> "CfgfactionEquipment"];

{
	_cfgNames pushback (configName _x);
}forEach _configArr;

{
	_role = _x select 1;
	
	// Call function to get all Role Items
	_tempItemArr = [_role] call UAMTlo_fnc_loadoutGetAllRoleItems;
	
	{
		if (_x in _itemHM) then {
			_tempArray = _itemHM get _x;
			_roletempArray = _tempArray select 4;
			_roleTempArray pushBackUnique _role;
			_tempArray set [4,_roleTempArray];
			_itemHM set [_x,_tempArray];
		}
		else {
			(_x call BIS_fnc_itemType) params ["_category", "_specificType"];

			_configMain = switch (true) do {
				case (isclass (configfile >> "CfGWeapons" >> _x)): {"CfGWeapons"};
				case (isclass (configfile >> "CfgMagazines" >> _x)): {"CfgMagazines"};
				case (isclass (configfile >> "CfgVehicles" >> _x)): {"CfgVehicles"};
				case (isclass (configfile >> "CfgGlasses" >> _x)): {"CfgGlasses"};
				default {"notFound"};
			};

			if !(_configMain isEqualTo "notFound") then {
				_name 		= [configFile >> _configMain >> _x >> "displayName"] call BIS_fnc_returnConfigEntry;
				_image		= [configFile >> _configMain >> _x >> "picture"] call BIS_fnc_returnConfigEntry;
				_description = ([configFile >> _configMain >> _x,"descriptionShort",""] call BIS_fnc_returnConfigEntry) regexReplace ["<br[\W ]*\/>", "\n"];

				if (_specificType in ["Throw", "SmokeShell", "Flare"]) then {_specificType = "Grenade"};

				if (_specificType == "AccessoryBipod" && {_x isKindOf ["CBA_MiscItem", configFile >> "CfgWeapons"]}) then {_specificType = "Item"};

				if ([configFile >> _configMain >> _x, "ACE_isMedicalItem",0] call BIS_fnc_returnConfigEntry == 1) then {
					_specificType = "Medikit";
				};

				if ([configFile >> _configMain >> _x, "ACE_isTool",0] call BIS_fnc_returnConfigEntry == 1) then {
					_specificType = "Item";
				};

				if ([configFile >> _configMain >> _x, "ace_explosives_placeable",0] call BIS_fnc_returnConfigEntry == 1) then {
					_specificType = "Mine";
				};

				_itemArray = [_x,_name,_image,_specificType,[_role],_description];
				_itemHM set [_x,_itemArray];
			};
		};	
	}forEach _tempItemArr;
}forEach _allRoles;

uiNamespace setVariable ["itemHM",_itemHM];

_itemHM;

