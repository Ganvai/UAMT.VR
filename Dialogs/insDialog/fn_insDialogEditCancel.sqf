//--------------------------------------------------------------------------------------------------------------------------
// Cancels the current insertion (HALO, helicopter or ground vehicles). Runs locally on the player who pressed the cancel button.
// Sets insertionCancel, waits until the control function and the execution script have cleaned up and resets all flags.
//--------------------------------------------------------------------------------------------------------------------------

// Nothing to cancel, or somebody else is already cancelling
if (missionNameSpace getVariable ["insertionActual",""] == "" || {missionNameSpace getVariable ["insertionCancel",false]}) exitWith {
	closeDialog 0;
};

// The insertion can not be cancelled anymore after all players are aboard
if (missionNameSpace getVariable ["insBoarded",false]) exitWith {
	["The insertion has already started and can not be cancelled anymore.", "Error"] call BIS_fnc_guiMessage;
};

private _insMethod = missionNameSpace getVariable ["insertionActual",""];

private _msg = "You are about to cancel the current Insertion. Are you sure you want to cancel it?";
private _result = [_msg, "Confirm Insertion CANCEL", true, true] call BIS_fnc_guiMessage;
if (!_result) exitWith {};

missionNameSpace setVariable ["insertionCancel",true,true];
missionNameSpace setVariable ["insertionActual","",true];

// Wait until the control function and the execution script have finished their cleanup
waitUntil {missionNameSpace getVariable ["insExecuteCancelled",false] && missionNameSpace getVariable ["insControlCancelled",false]};

missionNameSpace setVariable ["insertionCancel",false,true];
missionNameSpace setVariable ["insExecuteCancelled",false,true];
missionNameSpace setVariable ["insControlCancelled",false,true];
missionNameSpace setVariable ["insServerActive",false,true];

closeDialog 0;

_msg = format ["Insertion by %1 was cancelled. Coordinate with your team and setup a new Insertion Method.",_insMethod];
[_msg, "Insertion Cancelled"] call BIS_fnc_guiMessage;
