disableSerialization;

// Create the Supply Drop dialog
private _groupArr = [];
private _allRoles = [];

{
	private _role pushBackUnique (_x getVariable ["loadout",""]);
	if !(_role isEqualTo "") then {_allRoles pushBackUnique _role};
	_groupArr pushBackUnique group _x;
}forEach allPlayers;

uiNamespace setVariable ["sdpGroups",_groupArr];
uiNamespace setVariable ["sdpRoles",_allRoles];

// Get all items with fitting roles and config elements
_itemHM = [_allRoles] call sdpDialog_fnc_getAllItems;

_display = createDialog ["sdpInventoryDialog"];

//Set Images for Buttons
_ctrlPlusOne = _display displayCtrl 110;
_ctrlPlusOne ctrlSetText getMissionPath "Dialogs\single_forward_ca.paa";

_ctrlMinusOne = _display displayCtrl 111;
_ctrlMinusOne ctrlSetText getMissionPath "Dialogs\single_back_ca.paa";


_ctrlGroupFil = _display displayCtrl 101;
_ctrlGroupFil lbAdd "All Groups";
_ctrlGroupFil lbSetValue [0,999];

{
	_ctrlGroupFil lbAdd (groupID _x);
	_ctrlGroupFil lbSetValue [_forEachIndex + 1,_forEachIndex];
}forEach _groupArr;

_ctrlGroupFil lbSetCurSel 0;

// Create Box List Entries

_ctrlBox lbSetCurSel 0;

call sdpDialog_fnc_createBox;
