/*
	Text Input Dialog

	Usage (scheduled environment only, e.g. via spawn, because the function waits for the input):
	_text = [_description, _title, _button, _preset] call UAMTtextInput_fnc_textInputDialog;

	_description : Text shown above the input field
	_title       : Title of the frame (default "Text Input")
	_button      : Text of the button (default "Submit")
	_preset      : Text preset in the input field

	Returns: The entered text on Enter, Numpad Enter or button click.
	         On ESC or if the dialog is closed any other way: _preset.
*/
disableSerialization;

params ["_description",["_title","Text Input"],["_button","Submit"],["_preset",""]];

// Reset the input and store the preset for the unload handler
uiNamespace setVariable ["UAMT_displayInputText_input",nil];
uiNamespace setVariable ["UAMT_displayInputText_preset",_preset];

// Open the dialog and get its display
createDialog ["textInputDialog",true];
private _display = findDisplay 5963;
if (isNull _display) exitWith {_preset};

// Controls
private _ctrlPlaceholder = _display displayCtrl 1100;
private _ctrlFrame = _display displayCtrl 1110;
private _ctrlButton = _display displayCtrl 1600;
private _ctrlTextInput = _display displayCtrl 1000;

// Set texts
_ctrlPlaceholder ctrlSetText _description;
_ctrlFrame ctrlSetText _title;
_ctrlButton ctrlSetText _button;
_ctrlTextInput ctrlSetText _preset;

// ESC or any other way of closing: return the preset if there is no input yet
private _ehUnload = _display displayAddEventHandler ["Unload","
	if (isNil {uiNamespace getVariable 'UAMT_displayInputText_input'}) then {
		uiNamespace setVariable ['UAMT_displayInputText_input',uiNamespace getVariable ['UAMT_displayInputText_preset','']];
	};
"];

// Enter and Numpad Enter accept the text
private _ehKeyDown = _display displayAddEventHandler ["KeyDown","
	if ((_this select 1) in [28,156]) then {
		uiNamespace setVariable ['UAMT_displayInputText_input',ctrlText 1000];
	};
"];

// Wait until an input exists (button, Enter or unload)
waitUntil {!isNil {uiNamespace getVariable "UAMT_displayInputText_input"}};

// Take over the input and reset the variable
private _input = uiNamespace getVariable ["UAMT_displayInputText_input",_preset];
uiNamespace setVariable ["UAMT_displayInputText_input",nil];

// Only close the dialog if it is still open (otherwise a dialog underneath would be closed)
if (!isNull _display) then {
	_display displayRemoveEventHandler ["KeyDown",_ehKeyDown];
	_display displayRemoveEventHandler ["Unload",_ehUnload];
	closeDialog 2;
};

// Return the input
_input
