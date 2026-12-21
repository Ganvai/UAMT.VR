//--------------------------------------------------------------------------------------------------------------------------
// Gives the player the backpack back that was stored in the HALO crate and takes the parachute.
// Counterpart to UAMTins_fnc_insDialogDCSaveBackpack. Runs locally on the player.
//--------------------------------------------------------------------------------------------------------------------------

private _backpack = player getVariable ["savedBackpack",""];

if (_backpack == "") exitWith {
	["No Backpack stored.", "Error"] call BIS_fnc_guiMessage;
	closeDialog 0;
};

// Only swap when the player wears a parachute or no backpack at all, so no other backpack gets deleted
private _parachute = toLower (getMissionConfigValue "insHALOParachutes");
private _current = toLower (backpack player);

if !(_current == "" || {_current == _parachute} || {"parachute" in _current}) exitWith {
	["You are wearing another backpack than the parachute. Take it off or store it first.", "Error"] call BIS_fnc_guiMessage;
	closeDialog 0;
};

private _items = player getVariable ["savedItems",[]];

removeBackpack player;
player addBackpack _backpack;
{player addItemToBackpack _x;} forEach _items;

player setVariable ["savedItems",[]];
player setVariable ["savedBackpack",""];

["Backpack retrieved from cargo", "Backpack retrieved"] call BIS_fnc_guiMessage;

closeDialog 0;
