//-------------------------------------------------------------------------------
// Opens the keypad dialog. Started by the hold action of UAMT_fnc_createKeypad and runs on the player.
// The data is stored local in uiNamespace, so UAMT_fnc_inputKey and keypadConfirm can read it while the dialog is open.
//
// Attributes:
// _pad: Object - The keypad (tablet)
// _house: Object - The building with the locked doors
// _code: String - The code that unlocks the doors
// _doors: Array of Numbers - The door numbers that get unlocked
//-------------------------------------------------------------------------------
params ["_pad","_house","_code","_doors"];

// Has to be set before the dialog opens
uiNamespace setVariable ["doorKeypad_data",[_pad,_house,_code,_doors]];

createDialog ["doorKeypad",true];

playSound3D ["A3\Sounds_F_Orange\MissionSFX\orange_PeriodSwitch_Notification.wss",_pad];
