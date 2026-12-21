//--------------------------------------------------------------------------------------------------------------------------
// Ground vehicle insertion: asks the player for confirmation and starts carsExecute.sqf on the server.
// Called by the button in the insertion method dialog. Runs locally on the player.
//--------------------------------------------------------------------------------------------------------------------------

if (missionNameSpace getVariable ["insertionActual",""] != "") exitWith {
	["An Insertion Method was already setup. All inputs have been ignored.<br/><br/>Coordinate with your Team and avoid multiple Insertion requests!", "Error"] call BIS_fnc_guiMessage;
	closeDialog 0;
};

private _result = ["Do you want to insert by Car?", "Insertion", true, true] call BIS_fnc_guiMessage;

if (!_result) exitWith {};

closeDialog 0;

[[side player],"scripts\UAMTScripts\insertion\carsExecute.sqf"] remoteExec ["execVM",2];
