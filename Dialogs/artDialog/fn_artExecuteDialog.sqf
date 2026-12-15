if !(isServer) exitWith{};

params ["_targetPos", "_artIndex", "_ammoIndex", "_rounds", "_pattern", "_radius","_side","_caller",["_createMarker",true]];

if (missionNameSpace getVariable ["artiStatus",0] != 0) exitWith {
	["An artillery strike is already called and in progress. Wait until the Artilelry is available again and coordinate your Strike with the other units.", "Error"] remoteExec ["BIS_fnc_guiMessage",_caller];
};

// Get the artillery Array and check if call is correct
private _fullArti = missionNameSpace getVariable "fullArti";
if (_artIndex < 0 || _artIndex >= count _fullArti) exitWith {
	["Wrong Artillery Index", "Error"] remoteExec ["BIS_fnc_guiMessage",_caller];
};

// Get the artillery battery
private _battery = _fullArti select _artIndex;

// Get the ammo for the artillery
private _ammoArr = _battery select 2;
if (_ammoIndex < 0 || _ammoIndex >= count _ammoArr) exitWith {
	["Wrong Ammo Index", "Error"] remoteExec ["BIS_fnc_guiMessage",_caller];
};

// Check if all Turrets are alive
private _artiArr = ((_battery select 1) apply {missionNameSpace getVariable [_x,objNull]}) select {alive _x};
if (_artiArr isEqualTo []) exitWith {
	["No available artillery turrets.", "Error"] remoteExec ["BIS_fnc_guiMessage",_caller];
};

private _ammoEntry = _ammoArr select _ammoIndex;
private _artiAmmo = _ammoEntry select 0;
private _remaining = _ammoEntry select 2;

// Now, change the Artillery status
missionNameSpace setVariable ["artiStatus",2,true];

_artiAmmoRemaining = (((_fullArti select _artIndex) select 2) select _ammoIndex) select 2;
_artiNewAmmoCount = _artiAmmoRemaining - _rounds;
(((_fullArti select _artIndex) select 2) select _ammoIndex) set [2,_artiNewAmmoCount];
missionNameSpace setVariable ["fullArti",_fullArti,true];

//Firemode Code Variable for Pattern Fire Modes
_fireMode = {};
_artiETA = 0;

_artCount = (missionnamespace getVariable ["artiStrikeCount",0]) + 1;
missionnamespace setVariable ["artiStrikeCount",_artCount,true];

private _markers = [];

if (_createMarker) then {
	
	_mrkName = format ["_USER_DEFINED artMrk%1",_artCount];
	_mrkRadName = format ["_USER_DEFINED artRadMrk%1",_artCount];
	_mrkText = format ["Artillery Strike %1",_artCount];
	
	createMarker [_mrkName,_targetPos];
	_mrkName setMarkerAlpha 1;
	_mrkName setMarkerType "hd_destroy_noShadow";
	_mrkName setMarkerText _mrkText;

	createMarker [_mrkRadName,_targetPos];
	_mrkRadName setMarkerAlpha 1;
	_mrkRadName setMarkershape "ELLIPSE";
	_mrkRadName setMarkersize [_radius,_radius];

	_markers = [_mrkName,_mrkRadName];
};

// Make Objects from the String Array of Artillery Classnames
_artiArr = [];
{
	_obj = missionNamespace getVariable [_x, objNull];
	_artiArr pushback _obj;
} forEach _artillery;

// Calculating ETA Timer for ETA Message
_artiETA = _artiArr select 0 getArtilleryETA [_targetPos, _artiAmmo];

// Confirm Firemission Message
_artiMessage = format ["All Units be advised: Artillery Coordinates recieved. Starting Firemission. Splash ETA: %1 Seconds", round _artiETA];
[_artiMessage,"msg_ArtilleryStarting",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

// Set Timer for ETA Message
_timer = time;

switch _pattern do {
	case 1 : { _fireMode = {_pos = _targetPos getPos [_radius * random [- 1, 0, 1], random 180]} ; }; // Normal Distribution
	case 2 : { _fireMode = {_pos = _targetPos getPos [_radius * sqrt random 1, random 360]} ; }; //Random Area
	case 3 : { _fireMode = {_pos = _targetPos getPos [_radius * (1 - abs random [- 1, 0, 1]), random 360]} ; }; // Inverted normal distribution, random radius
	case 4 : { _fireMode = {_pos = _targetPos getPos [sqrt (_innerRadius^2 + random (_radius^2 - _innerRadius^2)), random 360]} ; }; // Random Area Ring
};

// Building Shots Array to distribute Rounds evenly on all Artillery Elements
_shotsArray = [];
_shotsArray resize [count _artiArr,0];

_rotator = 0;

for "_i" from 1 to _rounds do {
	_shotsArray set [_rotator,(_shotsArray select _rotator) + 1];

	_rotator = _rotator + 1;
	
	if (_rotator > (count _shotsArray) - 1) then {
		_rotator = 0;
	};
};

if (_pattern == 0) then {

	// Rapid Fire Mode
	_artiCount = count _artiArr;
	
	// Spawn Fire execution
	0 = [_artiArr,_artiAmmo,_targetPos,_shotsArray] spawn {
		
		params ["_artiArr","_artiAmmo","_targetPos","_shotsArray"];
		
		{		
			// Set the right Ammo for Firemission
			[_x,1] remoteExec ["setVehicleAmmo",_x];
			
			// Execute Firemission
			if ((_shotsArray select _forEachIndex) > 0) then {
				[_x, [_targetPos, _artiAmmo, (_shotsArray select _forEachIndex)]] remoteExec ["doArtilleryFire", _x];
			};
			
		}forEach _artiArr;
	};
	
	sleep 10;
	
	_t0 = time;
	waitUntil {sleep 2; unitReady (_artiArr select -1) || time - _t0 > 180};
}
else {
	//All other Fire Modes
	_spawnHandles = [];
	{
		_artiSpawn = [_x,_targetPos,_artiAmmo,_fireMode,(_shotsArray select _forEachIndex),_radius] spawn {
			params ["_arti","_targetPos","_ammo","_fireMode","_condition","_radius"];
			_pos = [0,0,0];
			
			for "_i" from 1 to _condition do {
				_innerRadius = _radius - 20;
				[_targetPos,_radius,_innerRadius] call _fireMode;
				
				[_arti, [_pos, _ammo, 1]] remoteExec ["doArtilleryFire", _arti];
				
				waitUntil {sleep 0.2; unitReady _arti;};
				
				if (!(canFire _arti)) then {diag_log format["Can not fire %1).", name _arti];};
				_arti setVehicleAmmo 1;	
			};
		};
		_spawnHandles pushBack _artiSpawn;
	}forEach _artiArr;
	
	waitUntil {sleep 1; {scriptDone _x} count _spawnHandles == count _artiArr};
};

["Be advised: All rounds out.","msg_ArtilleryRounds",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

if (time < (_timer + _artiETA)) then {
	waitUntil {sleep 1; time > _timer + _artiETA};
	["Be advised: Splash.","msg_ArtillerySplash",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
};

if !(_markers isEqualTo []) then {
	[_markers] spawn {
		params ["_markers"];
		sleep 60;
		{deleteMarker _x;}forEach _markers;
	};
};

missionNameSpace setVariable ["artiStatus",3,true];

// Is any ammo left in any battery?
private _ammoLeft = 0;
{
	{
		_ammoLeft = _ammoLeft + (_x select 2);
	}forEach (_x select 2);
}forEach (missionNameSpace getVariable ["fullArti",[]]);

if (_ammoLeft > 0) then {
	_cooldown = getMissionConfigValue "artiCooldown";

	_msg = format ["All Units: Fire Mission done. Preparing new Strike. ETA: %1 mike.",_cooldownMike];
	[_msg,_supportControlName,"msg_ArtilleryEnd",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

	sleep _cooldown;

	["Be advised: New Artillery Strike is available.","msg_ArtilleryAvailable",_side,_player] call UAMT_fnc_supportMessage;
	missionNameSpace setVariable ["artiStatus",0,true];
}
else {
	["All units, fire Mission done. This was the last strike available.","msg_ArtilleryLast",_side,_player] call UAMT_fnc_supportMessage;
	missionNameSpace setVariable ["artiStatus",4,true];
};




