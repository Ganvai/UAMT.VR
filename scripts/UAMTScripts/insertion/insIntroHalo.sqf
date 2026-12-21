//--------------------------------------------------------------------------------------------------------------------------
// HALO insertion intro (cutscene with title and ticker). Runs on every player, started by HALOexecute.sqf.
// Needs the camera markers insHaloCam1_1/_2 and insHaloCam2_1/_2 on the map.
//--------------------------------------------------------------------------------------------------------------------------
if (isDedicated) exitWith {};

private _ttline1 = format ["<t color='#ffffff' size='2'>%1</t>",getMissionConfigValue "introM"];
private _ttline2 = format ["<t color='#ffffff' size='2'>%1</t>",getMissionConfigValue "backgroundM"];
private _ttline3 = format ["<t color='#ffffff' size='2'>%1</t>",getMissionConfigValue "missionM"];
private _ttline4 = format ["<t color='#ffffff' size='1'>%1<br/>____________________</t><br/><t color='#ffffff' size='5'>%2</t><br/><br/><img image='images\Clan-Logo.paa' shadow='0' size='8'/>",getMissionConfigValue "titleHeader",getMissionConfigValue "title"];

sleep 4;

//Needed for fadeMusic to work
ace_hearing_disableVolumeUpdate = true;

// Set threshold for NVGs
private _dynLightBrightness = 50;
private _ambLight = 12;

//set Music to zero for FadeIn
0 fadeMusic 0;

// Debug Play, needed because sometimes Arma has problems starting a track
// that is not defined in the mission's CfgMusic.
playMusic ["MainTheme_F_Tank",167];

sleep 1;

playMusic ["MainTheme_F_Tank",167];
1 fadeMusic 1;

player action ["nvGogglesOff", player];

//Camera creating
private _camera = "camera" camCreate [0,0,0];
_camera cameraEffect ["internal","back"];

showCinemaBorder true;

private _target = vehicle player;
_camera camSetTarget _target;
_camera camCommit 0;

private _startPos = getMarkerPos ["insHaloCam1_1",true];
private _endPos = getMarkerPos ["insHaloCam1_2",true];

_camera camCommit 0;
_camera camSetPos _startPos;
_camera camCommit 0;

//NVG or not
if (((getLightingAt _camera ) select 3 )> _dynLightBrightness || ((getLightingAt _camera ) select 1 ) > _ambLight) then {
	camUseNVG false;
}
else {
	camUseNVG true;
};

_camera camSetPos _endPos;
_camera camCommit 12;

titleText [_ttline1, "PLAIN", 1, true, true];

waitUntil { camCommitted _camera; };

_startPos = getMarkerPos ["insHaloCam2_1",true];
_endPos = getMarkerPos ["insHaloCam2_2",true];

_camera camSetPos _startPos;
_camera camCommit 0;

//NVG or not
if (((getLightingAt _camera ) select 3 )> _dynLightBrightness || ((getLightingAt _camera ) select 1 ) > _ambLight) then {
	camUseNVG false;
}
else {
	camUseNVG true;
};

_camera camSetPos _endPos;
_camera camCommit 11;

titleText [_ttline2, "PLAIN", 1, true, true];

waitUntil { camCommitted _camera; };

private _pos = getPosATL _target;
_startPos = _target getRelPos [40, 170];
_endPos = _target getRelPos [40, 10];
_startPos set [2,((_pos select 2) * 2)];
_endPos set [2,((_pos select 2) * 2)];

_camera camSetPos _startPos;
_camera camCommit 0;

//NVG or not
if (((getLightingAt _camera ) select 3 )> _dynLightBrightness || ((getLightingAt _camera ) select 1 ) > _ambLight) then {
	camUseNVG false;
}
else {
	camUseNVG true;
};

_camera camSetPos _endPos;
_camera camCommit 11;

titleText [_ttline3, "PLAIN", 1, true, true];

waitUntil { camCommitted _camera; };

//-------------------------------------------------------------
// Title Screen
//-------------------------------------------------------------
//Camera destroying - terminates the 'camera view'
_camera CameraEffect ["Terminate","back"];
CamDestroy _camera;

//Show Title Screen
titleText [_ttline4, "PLAIN", 0.6, true, true];

sleep 6;

//Text Ticker
[[[(getMissionConfigValue "tickerCountry"),"size = '0.7' font='PuristaBold'"],["","<br/>"],[(getMissionConfigValue "tickerLocation"),"size = '0.7'","#aaaaaa"]],safeZoneX / 4, safeZoneH / 2,true,"<t font='PuristaBold'>%1</t>",[],{ false },true] spawn BIS_fnc_typeText2;	
sleep 8;
private _t = [daytime, "HH:MM"] call BIS_fnc_timeToString;			// time at missionstart as a string
[["Time: "+_t],safeZoneX / 4, safeZoneH / 2,true,"<t font='PuristaBold'>%1</t>",[],{ false },true] spawn BIS_fnc_typeText2;

ace_hearing_disableVolumeUpdate = false;
