params ["_newSelected",""];
_newIndex = 0;
_display = findDisplay 99100;
_ctrlPresets = _display displayCtrl 120;

lbClear _ctrlPresets;

_availablePresets = ([missionConfigFile >> "CfgSupplyPoint", "availablePresets", []] call BIS_fnc_returnConfigEntry);

_index = _ctrlPresets lbAdd ("No Preset");
_ctrlPresets lbSetData [_index,"NoPreset"];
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

_userPresets = missionNameSpace getVariable ["UAMTSppUserPresets",[]];

{
	_index = _ctrlPresets lbAdd (_x select 1);
	_ctrlPresets lbSetData [_index,"userpreset"];
	_ctrlPresets lbSetValue [_index,_forEachIndex];
	_ctrlPresets lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlPresets lbSetPictureColor [_index, [1,1,1,1]];
	_ctrlPresets lbSetPicture [_index, (getText (configFile >> "CfgVehicles" >> (_x select 2) >> "editorPreview"))];
}forEach _userPresets;

if !(_newSelected isEqualTo "") then {
	for "_i" from 0 to ((lbSize _ctrlPresets) -1) do {
	_text = _ctrlPresets lbText _i;
		if ( _text isEqualTo _newSelected ) then { _newIndex = _i; };
	};
};

_ctrlPresets lbSetCurSel _newIndex;
