//-----------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------
//
//							MCC_chapter_missionend.sqf
//
// Ends the Mission with an automatically generated Sequence configured in config.hpp.
// Can be called by Zeus or Mission lead via Mission Control Center.
//
// Can also be triggered via script (parameter "_scripted" = true).
//
// When scripted, it is possible to give a custom ending sequence which also needs
// a custom sleep value to end the mission when your custom sequence is finished.
//
// call in script:
// [[_success,_scripted,_customSeq,_customSleep],"scripts\UAMTScripts\MissionControlCenter\MCC_chapter_missionend.sqf"]remoteExec ["execVM",2];
//
// Values:
// _success: Bool (optional) - Defines if the preconfigured Text from config.hpp for Success or for Continue is shown
// _scripted: Bool (optional) - If true, the confirmation dialog "Do you want to end the Mission?" is not shown.
//                              Is always treated as true on a machine without interface (dedicated server).
// _customSeq: String (optional) - Path to your custom Sequence in your Missionfolder. It is started on all machines
//                                 with the parameters [_outroTrack,_line1,_line2,_line3] (track number and texts from config.hpp).
// _customSleep: Number (optional, needed when _customSeq is used) - Sleep time in seconds this script waits until it ends the Mission.
//                                 Ideally it should be as long as your custom ending sequence.
//                                 Is ignored when no _customSeq is set!
//
//-----------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------

params [["_success",true],["_scripted",false],["_customSeq",""],["_customSleep",0]];

// A machine without interface (dedicated server) cannot show the confirmation dialog
if (!hasInterface) then {_scripted = true;};

private _result = true;

if (!_scripted) then {
	sleep 0.5;
	_result = ["Do you want to end the Mission?", "Confirm", true, true] call BIS_fnc_guiMessage;
};

if (!_result) exitWith {};

private _outroTrack = 0;
private _line1 = "";
private _line2 = "";
private _line3 = "";

if (_success) then {
	_outroTrack = getMissionConfigValue "outroS";
	_line1 = getMissionConfigValue "successM";
	_line2 = getMissionConfigValue "secondSuccessM";
	_line3 = getMissionConfigValue "tySuccessM";
}
else {
	_outroTrack = getMissionConfigValue "outroC";
	_line1 = getMissionConfigValue "continueM";
	_line2 = getMissionConfigValue "secondContinueM";
	_line3 = getMissionConfigValue "tyContinueM";
};

if (_customSeq == "") then {
	[[_outroTrack,_line1,_line2,_line3],"scripts\UAMTScripts\MissionControlCenter\MCC_outro_generator.sqf"] remoteExec ["execVM"];

	// Runtime of MCC_outro_generator.sqf per track in seconds (startWait + 2.96 * wait of the track).
	// The track numbers are numbers in config.hpp. Keep this table in sync with the one in MCC_outro_generator.sqf!
	private _sleepy = switch (_outroTrack) do {
		case 1: {41};
		case 2: {77};
		case 3: {41};
		case 4: {55};
		case 5: {55};
		case 6: {39.5};
		case 7: {31.5};
		default {41};
	};

	// One second reserve, because sleep is bound to the frame rate
	sleep (_sleepy + 1);
}
else {
	[[_outroTrack,_line1,_line2,_line3],_customSeq] remoteExec ["execVM"];
	sleep _customSleep;
};

if (_success) then {
	["End1", true, 0, false, false] remoteExec ["BIS_fnc_endMission", 0, true];
}
else {
	["End2", true, 0, false, false] remoteExec ["BIS_fnc_endMission", 0, true];
};
