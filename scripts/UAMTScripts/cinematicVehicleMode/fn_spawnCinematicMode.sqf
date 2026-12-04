params ["_mode","_vehicle"];

_handle = "";

if (_mode isEqualTo "land") then {
    _handle = [] spawn UAMTcm_fnc_cinematicModeLand;
}
else {
    _handle = [] spawn UAMTcm_fnc_cinematicModeAir;
};

player setVariable ["cinematicModeHandle",_handle];

(findDisplay 46) displayAddEventHandler ["keyDown", {
    params ["_displayOrControl", "_key", "_shift", "_ctrl", "_alt"];
    if (_key == 57) then {
        _handle = player getVariable "cinematicModeHandle";
        _camera = player getVariable "cinematicModeCamera";
        terminate _handle;
        _camera CameraEffect ["Terminate","back"];
        CamDestroy _camera;
        _displayOrControl displayRemoveEventHandler ["keyDown",_thisEventHandler];
        cutText ["", "PLAIN"];
    };
}];
