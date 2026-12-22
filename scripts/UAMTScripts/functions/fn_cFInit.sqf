//----------------------------------------------------------------
//----------------------------------------------------------------
//
//		Casualty Feature Init
//
// Registers the Killed Event Handlers for the Casualty Feature
// (killed civilians and killed friendlies).
//
// The "Killed" Event Handler only fires on the machine where the
// unit is local. So this function has to run on the server AND on
// every Headless Client. Each unit is then handled exactly once by
// the machine that owns it.
//
// Called from initServer.sqf (server) and init.sqf (Headless Client).
// Players do not need the handlers, so do not call it on them.
//
// [] call UAMT_fnc_cFInit;
//
//----------------------------------------------------------------
//----------------------------------------------------------------

if (getMissionConfigValue "cFcivil" == "true") then {

	["CAManBase", "init", {
		if (side (_this select 0) == civilian) then {
			(_this select 0) addEventHandler ["Killed", {
				params ["_unit", "_killer", "_instigator", "_useEffects"];

					// Only real civilians count. side group is not changed by setCaptive (side _unit is civilian
					// for captive and for dead units), so Ambush units and other captives are skipped.
					if (side group _unit != civilian) exitWith {};

					private _shooter = if (isNull _instigator) then {_killer} else {_instigator};

					if (isPlayer _shooter) then {
					
					private _id = format ["civscriptid%1",_unit];
					private _text = format ["Civilian casualty. Suspected Shooter: %1.", name  _shooter];

					private _mrkr = createMarker [_id,getPosASL _unit];
					_mrkr setMarkerShape "ICON";
					_mrkr setMarkerType "hd_warning";
					_mrkr setMarkerText _text;
					_mrkr setMarkerColor "colorRed";
					_mrkr setMarkerAlpha 0.5;
					
					if (getMissionConfigValue "cFcivilMessages" isEqualTo "true") then {
						[_shooter] remoteExec ["UAMT_fnc_cFCivMessage",2];
					};
				};
			}];
		};
	}, true, [], true] call CBA_fnc_addClassEventHandler;
};

if (getMissionConfigValue "cFfriendlies" == "true") then {

	// Convert the configured side names once (not for every spawned unit)
	UAMT_cFFriendSides = (getMissionConfigValue "cFFriendlySides") apply {
		switch (toLower _x) do {
			case "west":        {west};
			case "east":        {east};
			case "independent": {independent};
			default             {sideUnknown};
		}
	};

	["CAManBase", "init", {
		if (side (_this select 0) in UAMT_cFFriendSides) then {
			(_this select 0) addEventHandler ["Killed", {
				params ["_unit", "_killer", "_instigator", "_useEffects"];

				private _shooter = if (isNull _instigator) then {_killer} else {_instigator};

				if (isPlayer _shooter) then {

					private _id = format ["cFscriptid%1",_unit];
					private _text = format ["Friendly casualty. Suspected Shooter: %1.", name  _shooter];

					private _mrkr = createMarker [_id,getPosASL _unit];
					_mrkr setMarkerShape "ICON";
					_mrkr setMarkerType "hd_warning";
					_mrkr setMarkerText _text;
					_mrkr setMarkerColor "colorRed";
					_mrkr setMarkerAlpha 0.5;

					if (getMissionConfigValue "cFfriendliesMessages" isEqualTo "true") then {
						[_shooter] remoteExec ["UAMT_fnc_cFFriendlyMessage",2];
					};
				};
			}];
		};
	}, true, [], true] call CBA_fnc_addClassEventHandler;
};
