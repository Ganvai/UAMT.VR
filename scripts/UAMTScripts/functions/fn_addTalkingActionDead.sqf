//-------------------------------------------------------------------
//-------------------------------------------------------------------
//
//				Talking Dead Action
//
// Adds a hold action "talk to <speaker>" to a unit and shows another
// text when the unit is dead.
// Meant for the init field of a unit in the Eden Editor, the action is
// added by the server for all players (and players joining later).
//
// [object,speaker,faction,text,dead Text] call UAMT_fnc_addTalkingActionDead;
//
// Attributes:
// object: Object that the Hold Action is attached to
// speaker: String - name of the Unit speaking to you
// faction: String - Defines the Color of the speakers name - available Options: BLU, IND, OPF, CIV
// text: String - Text displayed when the unit is still alive
// dead text: String - Text displayed when the unit is dead
// Don't use a single "&" or "<" in the texts.
//
// Example for Object init in Eden Editor:
// [this,"UN-Guard","IND","Text displayed when unit alive.","Text displayed when unit is dead."] call UAMT_fnc_addTalkingActionDead;
//-------------------------------------------------------------------
//-------------------------------------------------------------------

// Init fields run on every machine. Only the server adds the action (for all players and JIP).
if (!isServer) exitWith {};

params [["_object",objNull,[objNull]],["_speaker","Soldier",[""]],["_faction","BLU",[""]],["_text","",[""]],["_textDead","",[""]]];

if (isNull _object) exitWith {
	diag_log "UAMT addTalkingActionDead: No object given.";
};

private _color = switch (toUpper _faction) do {
	case "IND": {"#008000"};
	case "OPF": {"#800000"};
	case "CIV": {"#660080"};
	default {"#004C99"};
};

private _talkTo = format ["talk to %1",_speaker];
[
	_object,
	_talkTo,
	"\a3\missions_f_oldman\data\img\holdactions\holdAction_talk_ca.paa",
	"\a3\missions_f_oldman\data\img\holdactions\holdAction_talk_ca.paa",
	"_this distance _target < 3",
	"_caller distance _target < 3",
	{},
	{},
	{
		params ["_target","_caller","_actionId","_arguments"];
		_arguments params ["_speaker","_color","_text","_textDead"];
		private _message = "";

		if (alive _target) then {
			_message = format ["<t align = 'center' shadow = '2' color='%1' size='1.5' font='RobotoCondensedBold' >%2: </t><t color='#ffffff' size='1.5' font='RobotoCondensed' shadow = '2' >%3</t>",_color,_speaker,_text];
		}
		else {
			_message = format ["<t align = 'center' shadow = '2' color='#ffffff' size='1.5' font='RobotoCondensedBold' >%1</t>",_textDead];
		};

		titletext [_message, "PLAIN DOWN", 1, true, true];
	},
	{},
	[_speaker,_color,_text,_textDead],
	1,
	0,
	false,
	false
] remoteExec ["BIS_fnc_holdActionAdd", 0, _object];
