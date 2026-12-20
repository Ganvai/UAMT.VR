//----------------------------------------------------------------
//----------------------------------------------------------------
//
//			Loadout Dialog
//
// Opens the loadout dialog (paper or tablet) and fills the list
// with the roles the player has access to.
//
// Roles are defined in CfgRoles (CfgFactionEquipment.hpp):
// {"Display Name","Loadout Class",Access Level,{"Group Limit"}}
//
// A role is listed if
// - the player's access level (variable "loadoutAccess") is high
//   enough and the player's group is in the role's group limit, or
// - the player's group or variable name is in fullLoadouts, or
// - the role's group limit contains "ALL".
//
// call UAMTlod_fnc_loadoutDialogCreateDialog;
//
//----------------------------------------------------------------
//----------------------------------------------------------------

if (getMissionConfigValue "paperInterface" == "true") then {
	createDialog "loadoutDialogPaper";
}
else {
	createDialog "loadoutDialogTablet";
};

private _display = findDisplay 98003;
if (isNull _display) exitWith {};

private _listbox = _display displayCtrl 100;

private _accessLvl = player getVariable ["loadoutAccess",0];
private _groupID = groupID group player;
private _masterAccess = getMissionConfigValue "fullLoadouts";

private _roles = [missionConfigFile >> "CfgRoles" >> "roles"] call BIS_fnc_returnConfigEntry;
{
	private _roleAccessLvl = _x select 2;
	private _roleGroups = _x select 3;

	if ((_accessLvl >= _roleAccessLvl && _groupID in _roleGroups) || _groupID in _masterAccess || (vehicleVarName player) in _masterAccess || "ALL" in _roleGroups) then {
		private _index = _listbox lbAdd (_x select 0);
		_listbox lbSetData [_index,_x select 1];
	};
} forEach _roles;
