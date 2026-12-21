//------------------------------------------------------------------
//------------------------------------------------------------------
//
//						Ambient Fly By Execute
//
// Function to let a predefined Air Vehicle fly over the map from
// one position to another.
//
// Used by ambientFlyBy Feature in UAMT. Can be called by Missionmaker
// for specific Showcases.
//
// _vehicle CLASS - vehicle Class of the Air Vehicle you want to Spawn
// _startPos POS-Array - Starting Position of the Fly By
// _endPos POS-Array - End Position of the Fly By
// _AFBHeight NUMBER - Height the Vehicle will fly in.
// _speed NUMBER - Speed the vehicle will have. Attention: Larger Airplanes need higher speed
//					and also a higher starting height.
//
// example:
// [_vehicle,_startPos,_endPos,_AFBHeight,_speed] spawn UAMTafb_fnc_ambientFlyByExecute;
//
//------------------------------------------------------------------
//------------------------------------------------------------------
if !(isServer) exitWith {};

params ["_vehicle","_startPos","_endPos","_AFBHeight","_speed"];

private _dir = ([_startPos,_endPos] call BIS_fnc_DirTo);
// Spawning the Vehicle
private _AFBVehicle = createVehicle [_Vehicle, _startPos, [], 0, "FLY"];
_AFBVehicle setPos [(getpos _AFBVehicle # 0),(getpos _AFBVehicle # 1), _AFBHeight];
_AFBVehicle setDir _dir;
_AFBVehicle AllowDamage false;

// Spawning the Pilot
private _Pilot = CreateAgent ["B_Fighter_Pilot_F", [0,0,0], [], 0, "NONE"];
_Pilot MoveInDriver _AFBVehicle;
_Pilot setRank "SERGEANT";
_Pilot SetBehaviour "CARELESS";
_Pilot setCombatMode "BLUE";
_Pilot setSpeedMode "FULL";
_Pilot disableAI "FSM";

//Setting the Flight Height for the Vehicle
_AFBVehicle flyInHeight _AFBHeight;

_Pilot setCaptive true;

//Give Speed
_vel = velocity _AFBVehicle;
_AFBVehicle setVelocity [
	(_vel select 0) + (sin _dir * _speed), 
	(_vel select 1) + (cos _dir * _speed), 
	(_vel select 2)
];

//Setting the Waypoint for the FlyBy
_Pilot MoveTo _endPos;

private _distance = _startPos distance2D _endPos;

private _timeOut = time;
//Suspending until the Vehicle reached the Despawn Position
WaitUntil {sleep 2; (_startPos distance2D _AFBVehicle > _distance) || time - _timeOut > 360};

//Deleting Crew and Vehicle
DeleteVehicleCrew _AFBVehicle;
DeleteVehicle _AFBVehicle;	
