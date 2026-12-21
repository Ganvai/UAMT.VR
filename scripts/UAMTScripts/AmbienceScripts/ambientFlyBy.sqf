//------------------------------------------------------------------
//------------------------------------------------------------------
//
//						Ambient Fly By
//
// Spawns a vehicle randomly chosen from a List and lets them
// fly over a randomly chosen Players position.
// Planes are set to captive, won't engage anything and won't be
// engaged.
//
// Runs for the whole mission. Configured in config.cpp.
//
// Script is en enhancement / combination of AmbientFlyBy Scripts
// by Spiderman, SmartGun from TOB and R3vo from the BI Forums
// 
//------------------------------------------------------------------
//------------------------------------------------------------------
if (!isServer) exitWith {};

private _AFBHeightPlane = getMissionConfigValue "AFBPHeight";
private _AFBmaxTime = getMissionConfigValue "AFBmaxTime";
private _AFBmidTime = getMissionConfigValue "AFBmidTime";
private _AFBminTime = getMissionConfigValue "AFBminTime";
private _distance = getMissionConfigValue "AFBdistance";
private _vehicles = getMissionConfigValue "AFBVehicles";
private _rndMax = getMissionConfigValue "AFBAmount";


while {true} do {
	private _wait = random [_AFBminTime, _AFBmidTime, _AFBmaxTime];
	
	sleep _wait;
	
	// Only living players (no Headless Clients). If nobody is there, wait for the next round.
	private _players = (allPlayers - entities "HeadlessClient_F") select {alive _x};

	if (_players isEqualTo []) then {
		private _targetPos = position (selectRandom _players);

		private _vehicle = selectRandom _vehicles;

		private _AFBHeight = 50;
		private _speed = 50;

		if (_Vehicle isKindOf "plane") then {
			_AFBHeight = _AFBHeightPlane;
			_speed = 300;
		};

		private _dir = random 360;
		private _startPos = _targetPos getPos [_distance,_dir];
		private _endPos = _startPos getPos [(_distance * 2),(_dir + 180)];

		private _amount = round random [1,(_rndMax / 2),_rndMax];

		for "_i" from 1 to _amount do {

			[_vehicle,_startPos,_endPos,_AFBHeight,_speed] spawn UAMTafb_fnc_ambientFlyByExecute;

			sleep 2;
		};
	};
};
