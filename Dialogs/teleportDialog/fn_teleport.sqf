// The Teleport dialog is open (same idd for Tablet and Paper)
private _display = findDisplay 98003;
private _ctrl = _display displayCtrl 100;

private _index = lbCurSel _ctrl;
if (_index < 0) exitWith {hint "Select a group first."};

// Get the group from the list
private _group = (_ctrl getVariable ["groups",[]]) param [_index,grpNull];

// Living members of the group, without yourself
private _candidates = (units _group) select {alive _x && {_x != player}};

if (_candidates isEqualTo []) exitWith {
	hint "No other member of this group is available. Select another Group.";
};

private _target = _candidates select 0;

if (vehicle _target == _target) then {
	// Target is on foot: find a free position next to him
	private _centre = getPos _target;
	private _teleportLocation = [];
	private _maxDistance = 2;

	while { count _teleportLocation < 1 && {_maxDistance =< 50} } do {
		_teleportLocation = _centre findEmptyPosition [1, _maxDistance];
		_maxDistance = _maxDistance + 2;
	};

	// Force the teleport
	if (_maxDistance > 50) exitWith {
		_teleportLocation = _centre;
	};

	if (vehicle player != player) then {moveOut player};

	private _dmgAllowed = local player && isDamageAllowed player;
	private _dmgAllowedTarget = local _target && isDamageAllowed _target

	player allowDamage false;
	_target allowDamage false;
	player setPos _teleportLocation;

	if (_dmgAllowed) then {
		[] spawn {sleep 2; player allowDamage true;}
	};

	if (_dmgAllowedTarget) then {
		[_target] spawn {params ["_target"]; sleep 2;  _target allowDamage true;}
	};
}
else {
	// Target is in a vehicle: take a cargo seat
	if ((vehicle _target) emptyPositions "cargo" == 0) then {
		hint "No room in vehicle. Wait until your Group dismounted.";
	}
	else {
		if (vehicle player != player) then {moveOut player};
		player moveInCargo vehicle _target;
	};
};
