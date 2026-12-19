params ["_heliVeh","_heliGrp","_destination"];

// Declaring Function variables
private _timeout = false;
private _landed = false;
private _destroyed = false;
private _tO = time;
private _t1 = 0;
private _return = "";
private _startPos = getPosATL _heliVeh;

// Create Landing Pad for Helo
private _landingPad = "Land_HelipadEmpty_F" createVehicle _destination;

// Get the Crew
private _allInHeli = crew _heliVeh;
private _heliPlayers = [];

// Get all AI Units in the Helicopter and limit their AI so they don't break of the landing
{
	if (isPlayer _x) then {
		_heliPlayers pushBack _x;
	} else {
		if (_x in (units _heliGrp)) then {
            _x disableAI "AUTOCOMBAT";
            _x disableAI "AUTOTARGET";
            _x disableAI "TARGET";
            _x disableAI "COVER";
            _x disableAI "SUPPRESSION";
            _x setskill ["Courage",1.0];

            // Add Local Eventhandler to make it Zeus and HC proof
            _x addEventHandler ["Local", {
                params ["_entity", "_isLocal"];
                if (_islocal) then {
                    _entity disableAI "AUTOCOMBAT";
                    _entity disableAI "AUTOTARGET";
                    _entity disableAI "TARGET";
                    _entity disableAI "COVER";
                    _entity disableAI "SUPPRESSION";
                    _entity setskill ["Courage",1.0];
                };
            }];
        }
    };
}forEach _allInHeli;


// Calculate timeOut

// Get Max Speed of Helicopter
private _class = typeOf _heliVeh;
private _maxSpeed = getNumber (configFile >> "CfgVehicles" >> _class >> "maxSpeed");

// Set Maxspeed to 200 if not found
if (_maxSpeed <= 0) then {_maxSpeed = 200};

// Calculate average Speed as AI flies much slower
private _avgSpeed = (_maxSpeed * 0.5) / 3.6;

// Calculate flight distance
private _distance = (getPosATL _heliVeh) distance2D _destination;

// Calculate the flightTime
private _flightTime = _distance / _avgSpeed;

// Calculate a _timeOut value with a buffer
private _calcTimeout = _flightTime + 100;

// Make _timeOut at least 120 for short stretches
_calcTimeout = round (_calcTimeout max 120);


// Give the Helicopter a Waypoint to the _destination
private _wp1 = _heliGrp addWaypoint [_destination, 0];
_wp1 setWaypointType "MOVE";
_wp1 setWaypointStatements ["true", "vehicle this land ""GET IN"";"];
_wp1 setWaypointBehaviour "CARELESS";
_wp1 setWaypointCompletionRadius 30;

// Control Sleep to give Helicopter time to start
sleep 20;

waitUntil {sleep  1;

	if (((((velocity _heliVeh select 2) > -0.2 && (getPos _heliVeh select 2) < 0.8) || isTouchingGround _heliVeh) && _heliVeh distance2D _startPos > (_distance / 2) && _heliVeh distance2D _destination < 40) && canMove _heliVeh) then {
		_landed = true;
		_return = "landed";
	};

	if (time - _tO > _calcTimeout && _heliVeh distance2D _destination > 50 && canMove _heliVeh) then {
		_timeOut = true;
	};

	if (_heliVeh distance2D _destination < 50 || _timeOut) then {
        if (_t1 isEqualTo 0) then {
            _t1 = time;
        };

        if ((time - _t1 > 120 && canMove _heliVeh) || _timeOut) then {
            // Check if Damage was allowed anyways
            private _canBeDamaged = isDamageAllowed _heliVeh;

            // Disable Damage no matter what
            [_heliVeh,false] remoteExec ["allowDamage",_heliVeh];

            // Remove Velocity
            _heliVeh setVelocity [0,0,0];

            // Set the Helicopter to the Landing Pad
            private _hardLandingPos = getPos _landingPad;
            _heliVeh setPos [_hardLandingPos select 0, _hardLandingPos select 1, (_hardLandingPos select 2) + 1];

            _heliVeh setVelocity [0,0,0];

            // Remove fuel for Helicopter
            [_heliVeh, 0] remoteExec ["setFuel",_heliVeh];

            // Show Info message for Players on Helicopter
            [["Due to Arma being Arma, Helicopter was forced on its Landing Position","PLAIN",0.5]] remoteExec ["titletext",_heliPlayers];

            private _tHold = time;
            // Wait some time for players to get out or in
            waitUntil {sleep 1; ( { isPlayer _x } count (crew _heliVeh) == 0) || time > _tHold + 180 || !alive _heliVeh};

            // Give fuel back to the Helicopter.
            [_heliVeh, 1] remoteExec ["setFuel",_heliVeh];

            sleep 2;

            private _tHold = time;

            waitUntil {sleep 1; fuel _heliVeh > 0 || time > _tHold + 20 || !alive _heliVeh};

            // If Heli could be damaged before, set it back on
            if _canBeDamaged then {
                [_heliVeh,true] remoteExec ["allowDamage",_heliVeh];
            };

            _landed = true;
            _return = "forced";
        };
	};

	if !(canMove _heliVeh) then {
		_destroyed = true;
		_return = "destroyed";
	};

	_timeout || _landed || _destroyed
};

deleteVehicle _landingPad;

_return
