//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
//						Timer Function
//
// Shows a Countdown Timer as Hint in Optional Color and Sound
//
// Call in Multiplayer:
// [_timer,_title,_sound,_color] remoteExec ["UAMT_fnc_timer"];
//
// _timer = Number - Seconds the Timer counts down
// _title = String - Description standing above the Timer
// _sound = Boolean - Activates sound (Optional - default: true)
// _color = String - RGB color (Optional - default: ff0000 (Red) / 00ff00 for green or ffffff white f.e.)
//
// Credits go to Enigx from the Bohemia Arma Forum
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
if !(hasInterface) exitWith {};

params ["_timer","_title",["_sound",true],["_color","ff0000"]];

private _end = time + (_timer - 0.24) ;

// Shows the hint with the given seconds. (The minutes are used as hours for the format "HH:MM", so it shows MM:SS)
private _show = {
	params ["_left"];
	hintSilent parseText format [
		"<t font='PuristaMedium' size='1.25' color='#%3'>%2<br/><t size='2.25'>%1</t></t>",
		[(_left / 60) + 0.01,"HH:MM"] call BIS_fnc_timeToString,
		_title,
		_color
	];
};

while {time < _end} do {
	if (_sound) then {
		playSound "beep";
	};

	[ceil (_end - time)] call _show;

	sleep 1;
};

// Time is up
[0] call _show;

if (_sound) then {
	playSound "beep";
	sleep 0.12;
	playSound "beep";
	sleep 0.12;
	playSound "beep";
};
