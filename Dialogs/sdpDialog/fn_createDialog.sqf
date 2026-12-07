disableSerialization;

// Get all items with fitting roles and config elements
_itemHM = call sdpDialog_fnc_getAllItems;

// Create the Supply Point dialog
_groupArr = [];
_allRoles = [];

{
	_allRoles pushBackUnique (_x getVariable "loadout");
	_groupArr pushBackUnique group _x;
}forEach allPlayers;

uiNamespace setVariable ["sdpGroups",_groupArr];
uiNamespace setVariable ["sdpRoles",_allRoles];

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
