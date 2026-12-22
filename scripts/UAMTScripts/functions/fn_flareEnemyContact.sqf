//-------------------------------------------------------------------------------
//-------------------------------------------------------------------------------
//
//                      Flare Enemy Contact
//
// Makes a Group fire a white illumination flare when they have enemy in contact.
// Alternative is a red Signal Flare at day
//
// _group GROUP - The group to have the process running
// _flareForced STRING CLASSNAME - User can force the Flore/Smoke that is used
//
// [_group] spawn UAMT_fnc_flareEnemyContact;
//
//-------------------------------------------------------------------------------
//-------------------------------------------------------------------------------
if (!isServer) exitWith {};

// The function waits, so it has to run scheduled
if (!canSuspend) exitWith { _this spawn UAMT_fnc_flareEnemyContact; };

params ["_group",["_flareForced",""]];

if (isNull _group) exitWith {
	diag_log "UAMT flareEnemyContact: No group given.";
};

private _flare = "UGL_FlareWhite_Illumination_F";
private _groupDead = false;

private _isACEActive = isClass (configFile >> "CfgAmmo" >> "ACE_40mm_Flare_white");
private _isCUPActive = isClass (configFile >> "CfgPatches" >> "CUP_Weapons_WeaponsCore") || isClass (configFile >> "CfgPatches" >> "CUP_Creatures_People_Core");

waitUntil { sleep 2; _groupDead = ({alive _x} count units _group) isEqualTo 0; _groupDead || { behaviour leader _group isEqualTo "COMBAT" }};

if (_groupDead) exitWith {};

if (_flareForced isEqualTo "") then {
    if ( sunOrMoon < 0.4 ) then {
        if (_isACEActive) then {
            _flare = "ACE_40mm_Flare_white";
        }
        else {
            if (_isCUPActive) then {
                _flare = "CUP_FlareWhite_M203";
            };
        };
    }
    else {
        // TODO: Granaten gegen Tag Pondont austauschen
        _flare = "UGL_FlareRed_F";

        if (_isACEActive) then {
            _flare = "ACE_40mm_Flare_red";
        }
        else {
            if (_isCUPActive) then {
                _flare = "CUP_FlareRed_M203";
            };
        };
    };
}
else {
    _flare = _flareForced;
};

private _aliveUnits = (units _group) select {alive _x && {lifeState _x != "INCAPACITATED"} && {!(_x getVariable ["ACE_isUnconscious",false])}};

if (_aliveUnits isEqualTo []) exitWith {};

private _unit = _aliveUnits select 0;

private _unitPos = getPosATL _unit;

private _flarePos = [(_unitPos select 0), (_unitPos select 1), (_unitPos select 2) + 90];

private _flareObject = createVehicle [_flare, _flarePos, [], 0, "FLY"];
_flareObject setPosATL _flarePos;
_flareObject setVelocity [random 4 - 2, random 4 - 2, 0];

playSound3D ["A3\Sounds_F\weapons\Grenades\grenade_launcher_1.wss", _unit];
