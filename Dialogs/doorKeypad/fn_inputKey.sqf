//-------------------------------------------------------------------------------
// Adds a number to the input field of the keypad dialog. Called by the number buttons.
//
// Attributes:
// _number: String - The number that was pressed
//-------------------------------------------------------------------------------
params ["_number"];

private _data = uiNamespace getVariable ["doorKeypad_data",[]];
if (_data isEqualTo []) exitWith {};

private _pad = _data select 0;
private _code = _data select 2;

private _text = ctrlText 9900200;

//check if Keypad is already full
if (count _text >= count _code) exitWith {
	playSound3D ["a3\missions_f_beta\data\sounds\firing_drills\drill_start.wss",_pad];
};

playSound3D ["a3\missions_f_beta\data\sounds\firing_drills\timer.wss",_pad];

_text = _text + _number;

ctrlSetText [9900200,_text];
