//-----------------------------------------------------------------------------------------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------
//
// 			Heli Taxi Call
//
// Spawns one (or more) Helicopter that flies to the _pickUpMrk, lands there,
// waits until a player executes the "Start Heli" option and then
// flies to the _destMrk, lands there and waits until every player
// has left the vehicle. Then flies to the _despawnPosMrk where it gets
// deleted.
//
// The function has to run on the server.
//
// A control function that controls and submits fitting values to UAMT_fnc_heliTaxiFly 
//	
// Attributes:
// _spawnPosMrk : <ARRAY POSAGL> or <STRING> or Array of POSAGL or Strings. Position where the Helicopter is spawned. Can be position AGL, a String for a Marker name 
//					or an Array of several of these types. If multiple positions or markers are given, it spawns the amount of Helicopters. Must always be one of a type!
//					Don't mix position arrays with marker Names!
//
// _pickUpMrk : SAME as _spawnPosMrk. Where the helicopter lands and waits for players to give starting orders.
//				If multiple positions/markers are given, it needs to be of the same amount of _spawnPosMrk
//
// _destMrk:	SAME as _spawnPosMrk. Position where Helis land and wait until every player is out.
//
// _despawnPosMrk:	SAME as _spawnPosMrk. Position where the helicopter flies after all players left the vehicle at _destMrk. When reaching the position, it gets deleted
//
// _class: <STRING> Classname of Helicopter to spawn
//
// _voiceLines: <BOOL> If true, the function playes voicelines for the players to give information about their status. Needs UAMT sounds config for this.
//
// _marker: <BOOL> If true, markers for the helicopters will be drawn on the map.
//
// Call:
// [_spawnPosMrk,_pickUpMrk,_destMrk,_despawnPosMrk,_class,_voiceLines,_marker] call UAMT_fnc_heliTaxiCall;
//
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------
if (!isServer) exitWith {
	diag_log "ERROR UAMT_fnc_heliTaxiCall was called on client. This is not allowed. Only run this on the server. Use remoteExec ['UAMT_fnc_heliTaxiCall',2]";
};

params ["_spawnPosMrk","_pickUpMrk", "_destMrk","_despawnPosMrk", "_class", ["_voiceLines", true], ["_marker", true]];

//Variables
private _spawnPosArr = [];
private _pickUpPosArr = [];
private _destPosArr = [];
private _despawnPosArr = [];

// Is the return Array, giving back all helicopters
private _vehicleArr = [];

//Bringing _spawnPosMrk into right format
if (_spawnPosMrk isEqualType []) then {
	if (_spawnPosMrk select 0 isEqualType "") then {
		{
			_spawnPosArr pushback (getMarkerPos _x);
		}forEach _spawnPosMrk;
	}
	else {
		if (_spawnPosMrk select 0 isEqualType 1) then {
			_spawnPosArr pushback _spawnPosMrk;
		}
		else {
			_spawnPosArr = _spawnPosMrk;
		};
	};
}
else {
	_spawnPosArr pushback (getMarkerPos _spawnPosMrk);
};

private _amount = (count _spawnPosArr) - 1;

//Bringing _pickUpMrk into right format
if (typename _pickUpMrk == "ARRAY") then {
	if (typeName (_pickUpMrk select 0) == "STRING") then {
		{
			_pickUpPosArr pushback (getMarkerPos _x);
		}forEach _pickUpMrk;
	}
	else {
		if (typeName (_pickUpMrk select 0) == "SCALAR") then {
			_pickUpPosArr pushback _pickUpMrk;
		}
		else {
			_pickUpPosArr = _pickUpMrk;
		};
	};
}
else {
	_pickUpPosArr pushback (getMarkerPos _pickUpMrk);
};

//Bringing _destMrk into right format
if (typename _destMrk == "ARRAY") then {
	if (typeName (_destMrk select 0) == "STRING") then {
		{
			_destPosArr pushback (getMarkerPos _x);
		}forEach _destMrk;
	}
	else {
		if (typeName (_destMrk select 0) == "SCALAR") then {
			_destPosArr pushback _destMrk;
		}
		else {
			_destPosArr = _destMrk;
		};
	};
}
else {
	_destPosArr pushback (getMarkerPos _destMrk);
};

//Bringing _despawnPosMrk into right format
if  (count _despawnPosMrk > 0 ) then {
	if (typename _despawnPosMrk == "ARRAY") then {
		if (typeName (_despawnPosMrk select 0) == "STRING") then {
			{
				_despawnPosArr pushback (getMarkerPos _x);
			}forEach _despawnPosMrk;
		}
		else {
			if (typeName (_despawnPosMrk select 0) == "SCALAR") then {
				_despawnPosArr pushback _despawnPosMrk;
			}
			else {
				_despawnPosArr = _despawnPosMrk;
			};
		};
	}
	else {
		_despawnPosArr pushback (getMarkerPos _despawnPosMrk);
	};
};


// Catching some Errors early because damn, that could fuck up the rest XD
if (count _pickUpPosArr != count _spawnPosArr || {count _destPosArr != count _spawnPosArr} || {count _despawnPosArr > 0 && {count _despawnPosArr != count _spawnPosArr}}) exitWith {
	diag_log text "ERROR UAMT_fnc_heliTaxiCall. The amount of Spawn, PickUp, Destination (and Despawn) positions is not the same.";
	_vehicleArr
};

// Unique number for the marker names, so a second call does not collide with the markers of the first one
UAMT_heliTaxiCounter = (missionNamespace getVariable ["UAMT_heliTaxiCounter", 0]) + 1;
private _callId = UAMT_heliTaxiCounter;

// Loop to spawn multiple Helicopters and send them flying.
for "_i" from 0 to _amount do {

	// Get all positions
	private _spawnPos = _spawnPosArr select _i;
	private _pickupPos = _pickUpPosArr select _i;
	private _destPos = _destPosArr select _i;

	// If there is no despawn position, the helicopters will stay on the target lz.
	// The following function recognizes this by an empty array.
	private _despawnPos = [];
	if (count _despawnPosArr > 0) then {
		_despawnPos = _despawnPosArr select _i;
	};

	// Create map marker
	private _pickUpMapMarker = "";
	private _destMapMarker = "";

	if (_marker) then {
		// The name starts with _USER_DEFINED so all players can delete the marker on the map
		_pickUpMapMarker = createMarker [format ["_USER_DEFINED UAMT_taxiPickUp_%1_%2", _callId, _i], _pickupPos];
		_pickUpMapMarker setMarkerText format ["Pickup LZ %1", (_i + 1)];
		_pickUpMapMarker setMarkerType "hd_pickup";

		_destMapMarker = createMarker [format ["_USER_DEFINED UAMT_taxiDest_%1_%2", _callId, _i], _destPos];
		_destMapMarker setMarkerText format ["Drop-Off LZ %1", (_i + 1)];
		_destMapMarker setMarkerType "hd_pickup";
	};

	// Set position for spawn to 100 meter height
	_spawnPos = [_spawnPos select 0, _spawnPos select 1, 100];

	// Get direction to spawn heli
	private _dir = _spawnPos getDir _pickupPos;

	// Spawn the heli
	private _transVeh = [_spawnPos, _dir, _class, civilian] call BIS_fnc_spawnVehicle;

	// Get Variables for later use
	private _heliGrp = _transVeh select 2;
	private _heliVeh = _transVeh select 0;

	// Move Helicopter to the exact location
	_heliVeh setPos _spawnPos;

	// Add helicopter to return Array
	_vehicleArr pushBack _transVeh;

	// These AI pilots...
	_heliVeh allowDamage false;

	[_heliVeh, _heliGrp, _pickupPos, _destPos, _despawnPos, _pickUpMapMarker, _destMapMarker, _voiceLines] spawn UAMT_fnc_heliTaxiFly;
};

_vehicleArr;
