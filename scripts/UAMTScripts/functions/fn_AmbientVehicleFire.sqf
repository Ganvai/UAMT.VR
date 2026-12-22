//-------------------------------------------------------------------------------------------------
//-------------------------------------------------------------------------------------------------
//
//			Ambient Vehicle Fire
//
// Lets any vehicle shoot its main weapon in angle and height you define.
// With _salvo, it is able to shoot multiple rounds (for AAs or even flame tanks).
//
// Has to run on the machine where the vehicles are local (normally the server, vehicles with AI
// crew). Vehicles with a player inside or moved to a Headless Client won't fire.
//
// Call:
// [[vehicles],_angleH,_angleV,_salvo,_firepause,_cond] call UAMT_fnc_ambientVehicleFire;
//
// Attributes
// _vehicles : OBJECT or ARRAY of OBJECTS / the vehicles you want to let fire
//
// _angleH : NUMBER, Optional, default 90 / Horizontal angle in which the turret is moved
//											Should be somewhat narrow for Tanks (like 90)
//											For AAs even 360 is valid
//
// _angleV : NUMBER, Optional, default 50 / Height in meters at a distance of 100 m, at which the
//											vehicle will aim. This is the min height as well as
//											the random amount that will be added on top
//											(_angleV to 2 x _angleV). For example 50 aims at
//											about 27 to 45 degrees
//
// _salvo : NUMBER, Optional, default 1 / Amount of Shots that are fired in one salvo. For slow firing
//										  Vehicles like tanks this should always be 1. AA or Fire tanks
//										  can use larger numbers. Will get a slight random value +- 30 %
//
// _firepause : Number, Optional, default 20 / Defines length of Pause between two salvos. Has a slight
//												random value added +- 30%
//
// _cond : CODE, Optional, default {alive _vehicle} / Condition under which the vehicle fires. Must return bool!
//												The vehicle also stops firing when it is destroyed.
//
// Only one firing loop runs per vehicle. Calling the function again for a vehicle that is still
// firing (or finishing its last pause) does nothing for that vehicle.
//
// EXAMPLES:
//
// [tank] call UAMT_fnc_ambientVehicleFire;
// Vehicle named "tank" fires with default values
//
// [[aa],360,100,10,5,{aaFire}] call UAMT_fnc_ambientVehicleFire;
// Vehicle named "aa" fires in 360 degree salvos of 10 rounds with 5 seconds delay between salvo. Ends when the
// variable aaFire is set to false
//
// Credits
// Script by Jan
// Based on AmbientVehicleFire Script by IndeedPete
//-------------------------------------------------------------------------------------------------
//-------------------------------------------------------------------------------------------------

params [["_vehicles",[]],["_angleH",90],["_angleV",50],["_salvo",1],["_firePause",20],["_cond",{alive _vehicle}]];

private _vehicleArr = if (_vehicles isEqualType objNull) then {[_vehicles]} else {_vehicles};

{
	[_x,_angleH,_angleV,_salvo,_firePause,_cond] spawn {

		params ["_vehicle","_angleH","_angleV","_salvo","_firePause","_cond"];

		// Only one loop per vehicle
		private _free = false;
		isNil {
			if !(_vehicle getVariable ["UAMT_avfActive",false]) then {
				_vehicle setVariable ["UAMT_avfActive",true];
				_free = true;
			};
		};
		if (!_free) exitWith {};

		private _shots = 1;

		while {alive _vehicle && {call _cond}} do {
			_vehicle setVehicleAmmo 1;

			private _dir = (getDir _vehicle) + (random [((_angleH / 2) * -1),0,(_angleH / 2)]);
			private _pos = _vehicle getPos [100,_dir];
			_pos set [2,_angleV + (random _angleV)];

			_vehicle doWatch _pos;

			if (_salvo > 1) then {
				_shots = ceil random [(_salvo * 0.7),_salvo,(_salvo * 1.3)];
			};

			private _weapon = (weapons _vehicle) param [0,""];

			if (_weapon != "") then {
				for "_i" from 1 to _shots do {
					_vehicle fire _weapon;
					sleep 0.1;
				};
			};

			sleep (random [(_firePause * 0.7),_firePause,(_firePause * 1.3)]);
		};

		_vehicle setVariable ["UAMT_avfActive",false];
	};
} forEach _vehicleArr;
