/*
	Description:
	Returns all item class names a role can use (for the arsenal, Supply Drop and Supply Point).
	- reads all entries of the role in CfgLoadouts (including inherited ones)
	- replaces placeholders from CfgFactionEquipment with their contents
	- drops class names that don't exist in the game
	- replaces terminal and radio items depending on loaded mods

	Parameters:
		_this select 0: role (STRING) -> Loadout class (CfgLoadouts)

	Return values:
		ARRAY of class names
*/
params ["_role"];

private _tempItemArr = [];
private _cfgFactionItemArray = [];

// Variables for Role Config collection
private _configRoleItems = [];
private _configRoleArr = configProperties [missionConfigFile >> "CfgLoadouts" >> _role];
{
	_configRoleItems pushback (configName _x);
}forEach _configRoleArr;


// Variables for CfgFactionEquipment Cleanup
private _cfgNames = [];
private _configArr = configProperties [missionConfigFile >> "CfgFactionEquipment"];
{
	_cfgNames pushback (configName _x);
}forEach _configArr;

// Get All Role Items
{
    _tempItemArr pushback ([missionConfigFile >> "CfgLoadouts" >> _role, _x, ""] call BIS_fnc_returnConfigEntry);
}forEach _configRoleItems;

_tempItemArr = flatten _tempItemArr;
_tempItemArr = _tempItemArr select {_x isEqualType "" && {_x != ""}};
_tempItemArr = _tempItemArr arrayIntersect _tempItemArr;

// Replace Placeholders from CfgFactionEquipment
{
	private _loopItem = _x;
    if (_loopItem in _cfgNames) then {
        private _cfgFaction = ([missionConfigFile >> "CfgFactionEquipment", _loopItem, ""] call BIS_fnc_returnConfigEntry);
        if (_cfgFaction isEqualType []) then {
            _cfgFaction = flatten _cfgFaction;
            _cfgFaction = _cfgFaction select {_x isEqualType "" && {_x != ""}};
            _cfgFactionItemArray append _cfgFaction;
        }
        else {
            _cfgFactionItemArray pushBack _cfgFaction;
        };
    }
    else {
        private _isValidClass =
            isClass (configFile >> "CfgVehicles" >> _loopItem) ||
            isClass (configFile >> "CfgWeapons" >> _loopItem) ||
            isClass (configFile >> "CfgMagazines" >> _loopItem) ||
            isClass (configFile >> "CfgGlasses" >> _loopItem);

        if (_isValidClass) then {
            _cfgFactionItemArray pushBack _loopItem;
        };
    };
}forEach _tempItemArr;

private _cleanedArray = [_cfgFactionItemArray, _role] call UAMTlo_fnc_loadoutGetModSpecifics;

_cleanedArray;
