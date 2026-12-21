params ["_mode","_vehicle"];

private _handle = "";
player setVariable ["cinematicModeStop",false];

if (_mode isEqualTo "land") then {
    _handle = [] spawn UAMTcm_fnc_cinematicModeLand;
}
else {
    _handle = [] spawn UAMTcm_fnc_cinematicModeAir;
};

player setVariable ["cinematicModeHandle",_handle];

// SPACE only sets the flag, the camera script ends the mode and removes this handler
private _ehId = (findDisplay 46) displayAddEventHandler ["keyDown", {
    params ["", "_key"];
    if (_key == 57) then {
        player setVariable ["cinematicModeStop",true];
    };
    false
}];

player setVariable ["cinematicModeKeyEH",_ehId];
