disableSerialization;

private _display = findDisplay 99100;
private _ctrlPreset = _display displayCtrl 120;
private _currBox = uiNamespace getVariable ["sppBox",objNull];
private _ctrlInventoryLB = _display displayCtrl 108;
private _ctrlBox = _display displayCtrl 105;
private _index = 0;

private _presetClass = _ctrlPreset lbData (lbCurSel _ctrlPreset);
private _presetBox = "";
private _presetItems = [];

if (_presetClass isEqualTo "NoPreset") then {

    if (_currBox isNotEqualTo objNull) then {
        deleteVehicle _currBox;
    };

    _ctrlBox lbSetCurSel 0;

    _currBox = (_ctrlBox lbData (lbCurSel _ctrlBox)) createVehicle [0,0,-100];

    clearWeaponCargoGlobal _currBox;
    clearMagazineCargoGlobal _currBox;
    clearItemCargoGlobal _currBox;
    clearBackpackCargoGlobal _currBox;

    uiNamespace setVariable ["sppBox",_currBox];
}
else {

    if (_presetClass isEqualTo "userpreset") then {
        _presetIndex = _ctrlPreset lbValue (lbCurSel _ctrlPreset);
        _userPresetArray = missionNameSpace getVariable ["UAMTSppUserPresets",[]];

        _presetArray = _userPresetArray select _presetIndex;
        _presetBox = _presetArray select 2;
        _presetItems = _presetArray select 3;
    }
    else {
        _presetBox = ([missionConfigFile >> "CfgSupplyPoint" >> _presetClass, "box", ""] call BIS_fnc_returnConfigEntry);

        _presetItems = ([missionConfigFile >> "CfgSupplyPoint" >> _presetClass, "items", []] call BIS_fnc_returnConfigEntry);
    };

    // Delete a box if it already exists
    if (_currBox isNotEqualTo objNull) then {
        deleteVehicle _currBox;
    };

    // Create a new Box
    _currBox = _presetBox createVehicle [0,0,-100];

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
};

// Add Items to Preset
call sppDialog_fnc_updateInventory;
