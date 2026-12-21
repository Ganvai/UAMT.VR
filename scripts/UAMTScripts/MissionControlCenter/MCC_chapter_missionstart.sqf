//-----------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------
//
//							MCC_chapter_missionstart.sqf
//
// Starts the Mission with an automatically generated Sequence configured in config.hpp.
// Can be called by Zeus or Mission lead via Mission Control Center.
//
// Can also be triggered via script (parameter "_scripted" = true).
//
// When scripted, it is possible to give a custom starting sequence.
//
// call in script:
// [[_scripted,_customSeq],"scripts\UAMTScripts\MissionControlCenter\MCC_chapter_missionstart.sqf"]remoteExec ["execVM",2];
//
// Values:
// _scripted: Bool (optional) - If true, the confirmation dialog "Do you want to start the Mission?" is not shown.
//                              Is always treated as true on a machine without interface (dedicated server).
// _customSeq: String (optional) - Path to your custom Sequence in your Missionfolder
//
//-----------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------
params [["_scripted",false],["_customSeq",""]];

// A machine without interface (dedicated server) cannot show the confirmation dialog
if (!hasInterface) then {_scripted = true;};

private _result = true;

if (!_scripted) then {
	sleep 0.5;
	_result = ["Do you want to start the Mission?", "Confirm", true, true] call BIS_fnc_guiMessage;
};

if (!_result) exitWith {};

missionNameSpace setVariable ["missionStarted",true,true];

if (_customSeq == "") then {
	private _intro = getMissionConfigValue "intro";
	private _line1 = getMissionConfigValue "introM";
	private _line2 = getMissionConfigValue "backgroundM";
	private _line3 = getMissionConfigValue "missionM";
	private _titleHeader = getMissionConfigValue "titleHeader";
	private _title = getMissionConfigValue "title";
	private _tickerCountry = getMissionConfigValue "tickerCountry";
	private _tickerLocation = getMissionConfigValue "tickerLocation";

	[[_intro,_line1, _line2, _line3, _titleHeader, _title, _tickerCountry, _tickerLocation],"scripts\UAMTScripts\MissionControlCenter\MCC_intro_generator.sqf"] remoteExec ["execVM",[0, -2] select isDedicated];
}
else {
	_customSeq remoteExec ["execVM"];
};
