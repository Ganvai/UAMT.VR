disableserialization;

params ["_description",["_button","Submit"]];
// Get Display Control

_display = createDialog ["textInputDialog",true];

_ctrlPlaceholder = _display displayctrl 1100;
_ctrlButton = _display displayctrl 1600;

_ctrlPlaceholder ctrlsettext _description;
_ctrlButton ctrlsettext _button;

uiNamespace setVariable ["UAMT_displayInputText_input",nil];

waituntil {!isnil {uinamespace getvariable "UAMT_displayInputText_input"}};

_display closedisplay 2;

_input = uinamespace getvariable "UAMT_displayInputText_input";
uinamespace setvariable ["UAMT_displayInputText_input",nil];

titleText [_input, "PLAIN", 0.2];
_input
