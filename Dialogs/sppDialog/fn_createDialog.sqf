disableSerialization;
params ["_SupplyPoint","_sppDis","_sppDir"];

uiNameSpace setVariable ["SupplyPoint",_SupplyPoint];
uiNameSpace setVariable ["sppDis",_sppDis];
uiNameSpace setVariable ["sppDir",_sppDir];

// Get all items with fitting roles and config elements
_itemHM = call sppDialog_fnc_getAllItems;

// Create the Supply Point dialog
_groupArr = [];
_allRoles = [missionConfigFile >> "CfgRoles" >> "roles"] call BIS_fnc_returnConfigEntry;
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

_boxArray = ([missionConfigFile >> "CfgSupplyPoint", "sppBoxes", []] call BIS_fnc_returnConfigEntry);

{
	_index = _ctrlBox lbAdd (getText (configFile >> "CfgVehicles" >> _x >> "displayName"));
	_ctrlBox lbSetData [_index,_x];
	_ctrlBox lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlBox lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlBox lbSetPicture [_index, (getText (configFile >> "CfgVehicles" >> _x >> "editorPreview"))];
}forEach _boxArray;

_ctrlBox lbSetCurSel 0;

_ctrlPresets = _display displayCtrl 120;

_availablePresets = ([missionConfigFile >> "CfgSupplyPoint", "availablePresets", []] call BIS_fnc_returnConfigEntry);

_index = _ctrlPresets lbAdd ("No Preset");
_ctrlPresets lbSetData [_index,"No Preset"];
_ctrlPresets lbSetPictureColor [_index, [1,1,1,1]];
_ctrlPresets lbSetPictureColor [_index, [1,1,1,1]];
_ctrlPresets lbSetPicture [_index, ""];

{
	// Get all data from Preset class
	_presetName = ([missionConfigFile >> "CfgSupplyPoint" >> _x, "Name", ""] call BIS_fnc_returnConfigEntry);
	_presetBox = ([missionConfigFile >> "CfgSupplyPoint" >> _x, "Box", ""] call BIS_fnc_returnConfigEntry);

	_index = _ctrlPresets lbAdd (_presetName);
	_ctrlPresets lbSetData [_index,_x];
	_ctrlPresets lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlPresets lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlPresets lbSetPicture [_index, (getText (configFile >> "CfgVehicles" >> _presetBox >> "editorPreview"))];

}forEach _availablePresets;

_ctrlPresets lbSetCurSel 0;
