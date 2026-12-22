//-------------------------------------------------------------------
//-------------------------------------------------------------------
//
//				Add Inspect Action
//
// Creates a simple Inspect Hold Action with the parameters you give.
// Meant for the init field of an object in the Eden Editor, the action
// is added by the server for all players (and players joining later).
//
// [object,ItemName,Text,Highlight,delete] call UAMT_fnc_addInspectAction;
//
// Attributes:
// object: Object the Hold Action is attached to
// ItemName: String - Item Name shown in the Hold Action Popup
// text: String - Text that is shown when completing the action.
//					Don't use a single "&" or "<" in it (Structured Text), write "and" instead.
// Highlight: String (optional) - Default "None" - Colors the Text in a Highlighting color. Available Options: red, green, blue.
// delete: Boolean (optional) - Default false - When true, the object is deleted globally after using the action.
//												This makes it possible to use this for Mission critical Intel by checking
//												the object with the "alive" function in Arma.
//
// Example for Object Init in Eden Editor:
// [this,"Laptop","This is a Laptop"] call UAMT_fnc_addInspectAction;
// [this,"Laptop","This is a Laptop in red","red"] call UAMT_fnc_addInspectAction;
// [this,"Laptop","This is a Laptop that gets deleted","none",true] call UAMT_fnc_addInspectAction;
//-------------------------------------------------------------------
//-------------------------------------------------------------------

// Init fields run on every machine. Only the server adds the action (for all players and JIP).
if (!isDedicated) exitWith {};

params [["_object",objNull,[objNull]],["_item","Item",[""]],["_text","",[""]],["_highlight","None",[""]],["_delete",false,[false]]];

if (isNull _object) exitWith {
	diag_log "UAMT addInspectAction: No object given.";
};

private _color = switch (toLower _highlight) do {
	case "red": {"#ff0000"};
	case "green": {"#00ff00"};
	case "blue": {"#0000ff"};
	default {"#ffffff"};
};

private _talkTo = format ["inspect %1",_item];

[
	_object,
	_talkTo,
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"_this distance _target < 3",
	"_caller distance _target < 3",
	{},
	{},
	{
		params ["_target","_caller","_actionId","_arguments"];
		_arguments params ["_text","_color","_delete"];

		private _message = format ["<t align = 'center' shadow = '2' color='%1' size='1.5' font='RobotoCondensedBold' >%2</t>",_color,_text];

		titleText [_message, "PLAIN DOWN", 1, true, true];

		if (_delete) then {
			deleteVehicle _target;
		};
	},
	{},
	[_text,_color,_delete],
	1,
	0,
	false,
	false
] remoteExec ["BIS_fnc_holdActionAdd", 0, _object];
