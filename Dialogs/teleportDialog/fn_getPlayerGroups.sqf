params [["_ctrl",controlNull]];

if (isNull _ctrl) exitWith {};

// Groups with at least one living player (headless clients are no players in this sense)
private _groups = [];

{
	if (alive _x) then {
		_groups pushBackUnique (group _x);
	};
} forEach (allPlayers - entities "HeadlessClient_F");

_ctrl setVariable ["groups", _groups];

{
	_ctrl lbAdd (groupID _x);
} forEach _groups;
