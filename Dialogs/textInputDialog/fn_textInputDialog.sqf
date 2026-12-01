disableserialization;

params ["_description",["_title","Text Input"],["_button","Submit"],["_preset",""]];

// Get Display Control
_display = createDialog ["textInputDialog",true];

// Get all Controls
_ctrlPlaceholder = _display displayctrl 1100;
_ctrlFrame = _display displayctrl 1110;
_ctrlButton = _display displayctrl 1600;
_ctrlTextInput = _display displayctrl 1000;

// Set Text for Controls
_ctrlPlaceholder ctrlsettext _description;
_ctrlFrame ctrlsettext _title;
_ctrlButton ctrlsettext _button;
_ctrlTextInput ctrlsettext _preset;

// Predefine Text Input
uiNamespace setVariable ["UAMT_displayInputText_input",nil];

_display displayaddeventhandler ["unload","uinamespace setvariable ['UAMT_displayInputText_input',_preset];"];
_ehKeyDown = _display displayaddeventhandler ["keydown","   if ((_this select 1) == 1) then {uinamespace setvariable ['UAMT_displayInputText_input',_preset];};
                                                            if ((_this select 1) == 28) then {uinamespace setvariable ['UAMT_displayInputText_input',ctrlText 1000];};
                                                            if ((_this select 1) == 156) then {uinamespace setvariable ['UAMT_displayInputText_input',ctrlText 1000];};"];


// Wait until Textinput is not nil
waituntil {!isnil {uinamespace getvariable "UAMT_displayInputText_input"}};

_display displayremoveeventhandler ["keydown",_ehKeyDown];

// Save the input into a function local variable
private _input = uinamespace getvariable "UAMT_displayInputText_input";

// Reset the variable to be sure
uinamespace setvariable ["UAMT_displayInputText_input",nil];

// Close the dialog
closeDialog 2;

// Return the text input
_input
