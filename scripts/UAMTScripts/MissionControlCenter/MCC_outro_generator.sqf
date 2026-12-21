//-----------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------
//
//							MCC_outro_generator.sqf
//
// Generates the Outro sequence (music, camera and texts) that is shown on all players when the Mission ends.
// Started by MCC_chapter_missionend.sqf on all machines. Does nothing on a dedicated server.
//
// Values:
// _outro: Number (1 - 7) - Outro track, see config.hpp. Invalid values fall back to track 1.
// _line1: String - Text of the first screen
// _line2: String - Text of the second screen
// _tyUnderline: String - Text below the personal "Great work" message on the third screen
//
// The runtime of this sequence is about _startWait + 2.96 * _wait of the track. MCC_chapter_missionend.sqf
// waits that long before it ends the Mission. If you change _startWait or _wait, change the table there too!
//
//-----------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------

if (isDedicated) exitWith {};

params [["_outro",2],["_line1",""],["_line2",""],["_tyUnderline",""]];

// Fall back to track 1 for invalid values, so music and timing (see MCC_chapter_missionend.sqf) still fit together
if !(_outro in [1,2,3,4,5,6,7]) then {_outro = 1;};

//Initialising Variables
private _outroTrack = "";
private _trackStart = 0;
private _fadeInTime = 1;
private _startWait = 1;
private _wait = 1;
private _playerName = (toUpper profileName) splitString "" joinString " ";

private _ttLine1 = format ["<t color='#ffffff' size='3' font='RobotoCondensed' shadow = '2' >%1</t>",_line1];
private _ttLine2 = format ["<t color='#ffffff' size='3' font='RobotoCondensed' shadow = '2' >%1</t>",_line2];
private _ttLine3 = format ["<br/><br/><br/><br/><img image='images\Clan-Logo.paa' shadow='0' size='10'/><br/><br/><t color='#ffffff' size='3' font='RobotoCondensed' shadow = '2' >G R E A T   W O R K,   %1</t><br/><br/><t color='#ffffff' size='1.5' font='RobotoCondensed' shadow = '2' >%2</t>", _playerName,_tyUnderline];


//Switch to choose track and set Times
switch (_outro) do {
	case 1: {	// This is War Tank DLC Remix
				//set outroTrack
				_outroTrack = "MainTheme_F_Tank";
				//set Track start
				_trackStart = 167;
				//set fadeInTime
				_fadeInTime = 1;
				//set startWait
				_startWait = 2;
				//set wait
				_wait = 13;
	};
	case 2: {	// Welcome to Tanoa Pt 4
				//set outroTrack
				_outroTrack = "AmbientTrack02d_F_EXP";
				//set Track start
				_trackStart = 0;
				//set fadeInTime
				_fadeInTime = 1;
				//set startWait
				_startWait = 2;
				//set wait
				_wait = 25;
	};
	case 3: {	// Contact Outro 2
				//set outroTrack
				_outroTrack = "Music_Outro2_Ending";
				//set Track start
				_trackStart = 110;
				//set fadeInTime
				_fadeInTime = 1;
				//set startWait
				_startWait = 1;
				//set wait
				_wait = 13.3;
	};
	case 4: {	// This is War (6th Anniversary Remix)
				//set outroTrack
				_outroTrack = "LeadTrack01_F_6th_Anniversary_Remix";
				//set Track start
				_trackStart = 95;
				//set fadeInTime
				_fadeInTime = 1;
				//set startWait
				_startWait = 1;
				//set wait
				_wait = 18;
	};
	case 5: {	// Track_O_03
				//set outroTrack
				_outroTrack = "Track_O_03";
				//set Track start
				_trackStart = 35;
				//set fadeInTime
				_fadeInTime = 1;
				//set startWait
				_startWait = 1;
				//set wait
				_wait = 18;
	};
	case 6: {	// Track_O_12
				//set outroTrack
				_outroTrack = "Track_O_12";
				//set Track start
				_trackStart = 0;
				//set fadeInTime
				_fadeInTime = 1;
				//set startWait
				_startWait = 1;
				//set wait
				_wait = 13;
	};
	case 7: {	// Track_P_04
				//set outroTrack
				_outroTrack = "Track_P_04";
				//set Track start
				_trackStart = 115;
				//set fadeInTime
				_fadeInTime = 1;
				//set startWait
				_startWait = 1;
				//set wait
				_wait = 10.3;
	};
};

//Needed for fadeMusic to work
ace_hearing_disableVolumeUpdate = true;

// Set threshold for NVGs
private _dynLightBrightness = 50;
private _ambLight = 12;

//set Music to zero for FadeIn
0 fadeMusic 0;

// Debug Play, needed because sometimes Arma has problems starting a Track
// that is not defined in the Missions CfgMusic.
playMusic _outroTrack;

sleep 0.1;

playMusic [_outroTrack,_trackStart];
_fadeInTime fadeMusic 1;

sleep _startWait;

player action ["nvGogglesOff", player];

//Camera creating
private _camera = "camera" camCreate [0,0,0];
_camera cameraEffect ["internal","back"];
camUseNVG false;
showCinemaBorder true;

private _target = player;
private _height = 2;

_camera camSetpos position _target;
_camera camSettarget _target;
private _center = [position _target select 0, position _target select 1,_height];
_camera camSetPos _center;
_camera camSetTarget _target;
_camera camCommit 0;

//-------------------------------------------------------------
// Intro Message
//-------------------------------------------------------------
titleText [_ttLine1,"PLAIN DOWN", 2, true, true];

private _sleep = _wait / 120;

//Intro Cam Movement up from Player

private _range = 60;

_camera camSetRelPos [0,_range,4];
_camera camCommit 0;

//NVG or not
if (((getLightingAt _camera ) select 3 )> _dynLightBrightness || ((getLightingAt _camera ) select 1 ) > _ambLight) then {
	camUseNVG false;
}
else {
	camUseNVG true;
};

//Zoom in on Player
while {_range > -60} do {
	_range = _range - 1;

	_camera camSetRelPos [0,_range,4];
	_camera camCommit _sleep;
	sleep _sleep;
};

//-------------------------------------------------------------
// Background Message
//-------------------------------------------------------------
titleText [_ttLine2, "PLAIN DOWN", 3, true, true];

_sleep = _wait / 360;

//Background Cam Movement in circle
_height = 4;
private _angle = 0;
private _distance = 5;
private _maxAngle = 360;

_camera camSetRelPos [_distance*cos(_angle),_distance*sin(_angle),_height];
_camera camCommit 0;

//NVG or not
if (((getLightingAt _camera ) select 3 )> _dynLightBrightness || ((getLightingAt _camera ) select 1 ) > _ambLight) then {
	camUseNVG false;
}
else {
	camUseNVG true;
};

//Circle around Player
while {_angle < _maxAngle} do {
	_angle = _angle + 1;

	_camera camSetRelPos [_distance*cos(_angle),_distance*sin(_angle),_height];
	_camera camCommit _sleep;
	sleep _sleep;
};

//-------------------------------------------------------------
// Mission Message
//-------------------------------------------------------------
titleText [_ttLine3, "PLAIN", 3, true, true];

_sleep = _wait / 50;

//Mission Cam Movement
_height = 2;

_camera camSetRelPos [0,0,_height];
_camera camCommit 0;

//NVG or not
if (((getLightingAt _camera ) select 3 )> _dynLightBrightness || ((getLightingAt _camera ) select 1 ) > _ambLight) then {
	camUseNVG false;
}
else {
	camUseNVG true;
};

//Zoom out on top of Player
while {_height < 50} do {
	_height = _height + 1;

	_camera camSetRelPos [0,0,_height];
	_camera camCommit _sleep;
	sleep _sleep;
};

// Only reached when you test this sequence without ending the Mission (the Mission end stops it earlier)
sleep 5;
_camera cameraEffect ["Terminate","back"];
camDestroy _camera;

playMusic "";
0 fadeMusic 1;
ace_hearing_disableVolumeUpdate = false;
