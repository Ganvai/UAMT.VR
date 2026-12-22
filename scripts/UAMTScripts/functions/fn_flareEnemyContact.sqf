if (!isServer) exitWith {}

params ["_group"];

_flare = "F_40mm_White";
private _groupDead = false;

private _isACEActive = isClass (configFile >> "CfgAmmo" >> "ACE_40mm_Flare_white");
private _isCUPActive = isClass (configFile >> "CfgPatches" >> "CUP_Weapons_WeaponsCore") || isClass (configFile >> "CfgPatches" >> "CUP_Creatures_People_Core");

waitUntil { sleep 2; _groupDead = ({alive _x} count units _group) isEqualTo 0; _groupDead || { behaviour leader _group isEqualTo "COMBAT" }};

if (_groupDead) exitWith {};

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
    if (_isACEActive) then {
        _flare = "ACE_40mm_Flare_white";
    }
    else {
        if (_isCUPActive) then {
            _flare = "CUP_FlareWhite_M203";
        };
    };
};


private _firstAlive = (units _group) findIf { alive _x && lifestate _x isNotEqualTo "INCAPACITATED"};

if (_firstAlive isEqualTo -1) exitWith {};

private _unit = (units _group) select _firstAlive;

private _unitPos = getPosATL _unit;

private _flarePos = [(_unitPos select 0), (_unitPos select 1), (_unitPos select 2) + 90];

private _flareObject = createVehicle [_flare, _flarePos, [], 0, "FLY"];
_flareObject setPosATL _flarePos;
_flareObject setVelocity [random 2, random 2, 0];

playSound3D ["A3\Sounds_F\weapons\Grenades\grenade_launcher_1.wss", _unit];
