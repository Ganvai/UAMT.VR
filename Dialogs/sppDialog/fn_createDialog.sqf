disableSerialization;
params ["_SupplyPoint","_sppDis","_sppDir"];

uiNameSpace setVariable ["SupplyPoint",_SupplyPoint];
uiNameSpace setVariable ["sppDis",_sppDis];
uiNameSpace setVariable ["sppDir",_sppDir];

_boxArray = ([missionConfigFile >> "CfgSupplyPoint", "sppBoxes", []] call BIS_fnc_returnConfigEntry);

if (_boxArray isEqualTo []) exitWith {
	["The Supply Point has no boxes configured (CfgSupplyPoint >> sppBoxes).", "Error"] call BIS_fnc_guiMessage;
};

// Get all items with fitting roles and config elements
_itemHM = call sppDialog_fnc_getAllItems;

// Create the Supply Point dialog
_groupArr = [];
{
	_groupArr pushBackUnique group _x;
}forEach  allPlayers;

uiNamespace setVariable ["sppGroups",_groupArr];

_display = createDialog ["sppDialog"];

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

_ctrlBox = _display displayCtrl 105;

{
	_index = _ctrlBox lbAdd (getText (configFile >> "CfgVehicles" >> _x >> "displayName"));
	_ctrlBox lbSetData [_index,_x];
	_ctrlBox lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlBox lbSetPicture [_index, (getText (configFile >> "CfgVehicles" >> _x >> "editorPreview"))];
}forEach _boxArray;

_ctrlBox lbSetCurSel 0;

call sppDialog_fnc_createBox;
call sppDialog_fnc_getPresets;
