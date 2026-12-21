//-------------------------------------------------------------------------------
// Checks the input of the keypad dialog. With the correct code the doors are unlocked and the dialog is closed.
// Called by the confirm button and the Enter keys.
//-------------------------------------------------------------------------------

// The Enter key can be pressed again while the dialog is closing
if (isNull (findDisplay 99002)) exitWith {};

private _data = uiNamespace getVariable ["doorKeypad_data",[]];
if (_data isEqualTo []) exitWith {};

_data params ["_pad","_house","_code","_doors"];

private _input = ctrlText 9900200;

if (_code isNotEqualTo _input) exitWith {
	playSound3D ["a3\missions_f_beta\data\sounds\firing_drills\drill_start.wss",_pad];
};

playSound3D ["a3\missions_f_beta\data\sounds\firing_drills\drill_finish.wss",_pad];

_pad setObjectTextureGlobal [0,"Dialogs\keypad_unlocked_CO.paa"];

{
	private _doorName = format ["bis_disabled_Door_%1",_x];
	_house setVariable [_doorName,0,true];
}forEach _doors;

closeDialog 1;

playSound3D ["a3\missions_f_beta\data\sounds\firing_drills\target_pop-up_large.wss",_pad];
