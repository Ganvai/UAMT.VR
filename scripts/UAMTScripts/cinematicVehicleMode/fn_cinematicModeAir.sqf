player action ["nvGogglesOff", player];

//Camera creating
_camera = "camera" camCreate [0,0,0];
_camera cameraEffect ["internal","back"];
camUseNVG false;
showCinemaBorder true;

// Set variable for Eventhandler Exit
player setVariable ["cinematicModeCamera",_camera];

// variables
private _target = vehicle player;
private _dynLightBrightness = 50;
private _ambLight = 12;
private _vehCamDist = 0;

private _relCamPos = [];
private _rnd = 0;
private _lastCam = 0;
private _height = 10;
private _angle = 20;
private _distance = 20;
private _minTime = 2;
private _maxTime = 10;
private _originalDistance = 10;
_case = 1;

private _code = {true};
// Deactivate NVG Overlay
player action ["nvGogglesOff", player];

// Make Camera Target the players vehicle
_camera camSetTarget _target;

// Show Keybind for Exit
titleText ["Cinematic Mode - Exit with SPACE", "PLAIN DOWN", 3, true, true];

while {true} do {

    _rnd = floor random 5;

    while {_rnd == _lastCam} do {
        _rnd = floor random 5;
    };

    _rndMinus = 5;

    switch (_rnd) do {
        // Front right high
        case 1: {_distance = (random 100) + 100;_angle = (random 70) + 10;_relCamPos = _target getRelPos [_distance,_angle];_height = random 50; _rndMinus = round (random 5); _minTime = 7;_maxTime = 12;_lastCam = 1;};
        // Front left high
        case 2: {_distance = (random 100) + 100;_angle = (random 70) + 280;_relCamPos = _target getRelPos [_distance,_angle];_height = random 50; _rndMinus = round (random 5); _minTime = 7;_maxTime = 12;_lastCam = 2;};
        // Birdseye
        case 3: {_distance = 50; _angle = 5;_relCamPos = _target getRelPos [_distance,_angle];_height = (random 100) + 100;_minTime = 10;_maxTime = 20;_lastCam = 3;};
        // Ground
        case 4: {_distance = 50; _angle = 0; _relCamPos = _target getRelPos [_distance,_angle]; _height = -5; _minTime = 5; _maxTime = 15; _lastCam = 4;};
        // Default
        default {_distance = (random 80) + 100;_angle = random 360;_relCamPos = _target getRelPos [_distance,_angle]; _height = random 50;  _rndMinus = round (random 5); _minTime = 5; _maxTime = 15; _lastCam = 5;};
    };

    // Make sure the Camera is not under the ground
    _pos = (getPosATL _target) select 2;

    if (_rndMinus > 2) then {
        _height = _pos + _height;
    }
    else {
        _height = _pos - _height;
    };

    if ( _height < 5 ) then {
        _height = 5;
    };

    _camera camSetPos [_relCamPos select 0,_relCamPos select 1,_height];
    _camera camCommit 0;
    _msg = format ["Cinematic Mode Air: %1 - Height: %2",_lastCam,_height];
    titleText [_msg, "PLAIN DOWN", 3, true, true];

    _time = time;
    _originalDistance = _target distance2D _camera;

    waitUntil {sleep 1; (((_target distance2D _camera) > _originalDistance)  && ((time - _time) > _minTime) ) || ((time - _time) > _maxTime)};
};

_camera CameraEffect ["Terminate","back"];
CamDestroy _camera;
