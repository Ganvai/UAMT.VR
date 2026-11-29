disableSerialization;

diag_log text "Load Preset Function started";

_display = findDisplay 99100;
_ctrlPreset = _display displayCtrl 120;
_currBox = uiNamespace getVariable ["sppBox",objNull];
_ctrlInventoryLB = _display displayCtrl 108;
_ctrlBox = _display displayCtrl 105;
_index = 0;

_presetClass = _ctrlPreset lbData (lbCurSel _ctrlPreset);
diag_log text format ["Load Preset - Preset Class: %1",_presetClass];

_presetBox = ([missionConfigFile >> "CfgSupplyPoint" >> _presetClass, "box", ""] call BIS_fnc_returnConfigEntry);
diag_log text format ["Load Preset - Preset Box: %1",_presetBox];

_presetItems = ([missionConfigFile >> "CfgSupplyPoint" >> _presetClass, "items", []] call BIS_fnc_returnConfigEntry);
diag_log text format ["Load Preset - Preset Items: %1",str _presetItems];

// Delete a box if it already exists
if (_currBox isNotEqualTo objNull) then {
	deleteVehicle _currBox;
};

// Create a new Box
_currBox = _presetBox createVehicle [0,0,-100];

diag_log text "Load Preset Created new Box";

// Make sure Box is empty
clearWeaponCargoGlobal _currBox;
clearMagazineCargoGlobal _currBox;
clearItemCargoGlobal _currBox;
clearBackpackCargoGlobal _currBox;

// Add items to Box
{
    diag_log text "Load Preset Adding Item to box";
    _currBox addItemCargoGlobal [_x select 0, _x select 1];
    _currBox addBackpackCargoGlobal [_x select 0, _x select 1];
}forEach _presetItems;

uiNamespace setVariable ["sppBox",_currBox];

// Select Box in Box list
_foundIndex = -1;

for "_i" from 0 to ((lbSize _ctrlBox) - 1) do {
    if ((_ctrlBox lbData _i) isEqualTo _presetBox) exitWith {
        _foundIndex = _i;
    };
};

if (_foundIndex == -1) then {
	_index = _ctrlBox lbAdd (getText (configFile >> "CfgVehicles" >> _presetBox >> "displayName"));
	_ctrlBox lbSetData [_index,_presetBox];
	_ctrlBox lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlBox lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlBox lbSetPicture [_index, (getText (configFile >> "CfgVehicles" >> _presetBox >> "editorPreview"))];
	_ctrlBox lbSetCurSel _index;
}
else {
    _ctrlBox lbSetCurSel _foundIndex;
};

// Add Items to Preset
call sppDialog_fnc_updateInventory;
