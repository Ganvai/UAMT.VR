disableSerialization;

private _display = findDisplay 99100;
private _currBox = uiNamespace getVariable ["sppBox",objNull];

private _cargo = [];
private _cargoPresetArray = [];

if (_currBox isNotEqualTo objNull) then {
    _cargo = [_currBox] call sppDialog_fnc_getBoxCargo;

    //if (_cargo isEqualTo [[],[]]) exitWith {};

    private _boxType = typeOf _currBox;

    private _itemString = "";
	for "_i" from 0 to (count (_cargo select 0) - 1) do {
		_cargoPresetArray pushback [((_cargo select 0) select _i), ((_cargo select 1) select _i)];
		_string = format ['{"%1",%2},',((_cargo select 0) select _i), ((_cargo select 1) select _i)];
		_itemString = _itemString + _string;
	};

    _itemString = _itemString select [0, ((count _itemString) - 1) max 0];

    _name = ["Supply Point","Name the Preset","Submit","User Preset"] call UAMTTextInput_fnc_textInputDialog;

    // Quotation marks would break the config line in the clipboard
    _name = _name regexReplace ["""",""];

    // Empty name: use the default name
    if (_name isEqualTo "") then {_name = "User Preset"};

    _userPresetArray = missionNameSpace getVariable ["UAMTSppUserPresets",[]];

    _presetArray = ["userPreset",_name,_boxType,_cargoPresetArray];

    _className = _name regexReplace ["[^A-Za-z0-9_]",""];
    _clipboardString = format ['class %1 {name = "%2"; box = "%3"; items[] = {%4};};',_className,_name,_boxType,_itemString];
    copyToClipboard _clipboardString;

    _userPresetArray pushback _presetArray;

    missionNameSpace setVariable ["UAMTSppUserPresets",_userPresetArray,true];

    [_name] call sppDialog_fnc_getPresets;
}
else {
    //Error Message
};
