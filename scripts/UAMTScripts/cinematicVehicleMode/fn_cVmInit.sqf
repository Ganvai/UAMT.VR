if (!hasInterface) exitWith {};

private _vehicle = vehicle player;
private _cVmMode = "";

private _handle = player getVariable ["cinematicModeHandle",scriptNull];

// Already running
if (!isNull _handle && {!scriptDone _handle}) exitWith {};

private _crew = fullCrew _vehicle;
private _role = "";
private _personTurret = false;

{
    if (_x select 0 == player) exitWith { _role = _x select 1; _personTurret = _x select 4};
}forEach _crew;

if ( (_role isNotEqualTo "cargo") && !(_role isEqualTo "turret" && _personTurret)) exitWith {
    private _msg = "Uh, better focus on your task at hand.";
    if (_role isEqualTo "driver") then { _msg = "Oh my god, who is driving this thing? Oh right, its you. So maybe we focus on the street?";};
    if (_role isEqualTo "gunner") then  { _msg = "Mh, maybe you should keep your eyes open and focus on the very expensive and deadly vehicle we are in?";};
    if (_role isEqualTo "commander") then  { _msg = "Oh right, you are commanding this vehicle. Ha, damn, maybe we focus on that, huh?";};
    if (_role isEqualTo "turret") then  { _msg = "Oh right, you can control very deadly guns from your seat. Huh, maybe we focus on that, okay?";};
    titleText [_msg, "PLAIN DOWN", 0.5, true, true];
};

if (_vehicle isKindOf "LandVehicle") then {
    _cVmMode = "land";
}
else {
    _cVmMode = "air";
};

[_cVmMode,_vehicle] call UAMTcm_fnc_spawnCinematicMode;
