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

    _rnd = floor random 7;

    while {_rnd == _lastCam} do {
        _rnd = floor random 7;
    };

    switch (_rnd) do {
        // Front right high
        case 1: {_distance = (random 70) + 30;_angle = (random 70) + 10;_relCamPos = _target getRelPos [_distance,_angle];_height = random [10,15,20];_minTime = 7;_maxTime = 12;_lastCam = 1;};
        // Front left high
        case 2: {_distance = (random 70) + 30;_angle = (random 70) + 280;_relCamPos = _target getRelPos [_distance,_angle];_height = random [10,15,20];_minTime = 7;_maxTime = 12;_lastCam = 2;};
        // Front right low
        case 3: {_distance = (random 20) + 5;_angle = (random 70) + 10;_relCamPos = _target getRelPos [_distance,_angle];_height = random [2,4,8];_minTime = 4;_maxTime = 10;_lastCam = 3;};
        // Front left low
        case 4: {_distance = (random 20) + 5;_angle = (random 70) + 280;_relCamPos = _target getRelPos [_distance,_angle];_height = random [2,4,8];_minTime = 4;_maxTime = 10;_lastCam = 4;};
        // Birdseye
        case 5: {_distance = random [50,70,90];_angle = 45;_relCamPos = _target getRelPos [_distance,_angle];_height = random [40,60,80];_minTime = 10;_maxTime = 20;_lastCam = 5;};
        // Ground
        case 6: {_distance = random [5,10,20];_angle = 0;_relCamPos = _target getRelPos [_distance,_angle];_height = 0.3;_minTime = 4;_maxTime = 8;_lastCam = 6;};
        default {_distance = random [10,20,40];_angle = random [20,40,60];_relCamPos = _target getRelPos [_distance,_angle];_height = random [10,15,20];_minTime = 5;_maxTime = 15;_lastCam = 1;};
    };

    _camera camSetPos [_relCamPos select 0,_relCamPos select 1,(_relCamPos select 2) + _height];
    _camera camCommit 0;
    _msg = format ["Cinematic Mode: %1",_case];
    titleText [_msg, "PLAIN DOWN", 3, true, true];

    _time = time;
    _originalDistance = _target distance2D _camera;

    waitUntil {sleep 1; (((_target distance2D _camera) > _originalDistance)  && ((time - _time) > _minTime) ) || ((time - _time) > _maxTime)};
};

_camera CameraEffect ["Terminate","back"];
CamDestroy _camera;
