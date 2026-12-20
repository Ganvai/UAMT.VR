if (!isServer) exitWith {};

params ["_targetPos","_side","_ammoID","_player",["_createMarker",true]];

private _ok = false;

isNil {
    private _rounds = missionNameSpace getVariable [["vlsHERounds","vlsClusterRounds"] select (_ammoID == 1),0];
    if ((missionNameSpace getVariable ["vlsStatus",0]) < 2 && _rounds > 0) then {
        missionNameSpace setVariable ["vlsStatus",2,true];
        _ok = true;
    };
};
if (!_ok) exitWith {};

private _vlsObj = missionNameSpace getVariable [(getMissionConfigValue "vlsName"),objNull];
missionNameSpace setVariable ["vlsMissile",objNull,true];

["Coordinates recieved. Preparing missile launch." ,"msg_vlsPrepare",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

private _vlsCount = (missionNameSpace getVariable ["vlsCount",0]) + 1;
missionNameSpace setVariable ["vlsCount",_vlsCount,true];

private _vlsMrk = "";
if (_createMarker) then {
	_vlsMrk = format ["_USER_DEFINED vlsMrk %1",_vlsCount];
	private _vlsMrkText = format ["VLS Target %1",_vlsCount];

	createMarker [_vlsMrk,_targetPos];
	_vlsMrk setMarkerAlpha 1;
	_vlsMrk setMarkerType "hd_destroy_noShadow";
	_vlsMrk setMarkerText _vlsMrkText;
};

_vlsObj setVehicleAmmo 1;

private _ammo  = "magazine_Missiles_Cruise_01_x18";
if (_ammoID == 1) then {_ammo = "magazine_Missiles_Cruise_01_Cluster_x18"};

if ( _ammo != _vlsObj currentMagazineTurret [0] ) then {
	_vlsObj loadMagazine [[0],"weapon_VLS_01",_ammo];

	["Reloading Missile Array. Time to launch: 2.5 mike!" ,"msg_vlsReload",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
};

sleep 1;

private _timeOut = time;
waitUntil {sleep 1; (weaponState [_vlsObj,[0]] #6 == 0 && weaponState [_vlsObj,[0]] #5 == 0) || (time - _timeOut > 240) };

if (time - _timeOut > 240) exitWith {
	["All units be advised: Reloading failed to mechanical issues. VLS Strike was aborted." ,"msg_vlsAborted",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
	_vlsCount = (missionNameSpace getVariable ["vlsCount",0]) - 1;
	missionNameSpace setVariable ["vlsCount",_vlsCount,true];

	deleteMarker _vlsMrk;

	missionNameSpace setVariable ["vlsStatus",0,true];
};

["All units be advised: Missile away!" ,"msg_vlsAway",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

sleep (getMissionConfigValue "vlsDelay");

_target = createVehicle ["Land_HelipadEmpty_F",_targetPos];

sleep  5;

_vlsObj setVehicleReceiveRemoteTargets true;
_side reportRemoteTarget [_target,1000];
_vlsObj doWatch _target;
_vlsObj enableAI "FIREWEAPON";
_vlsObj fireAtTarget [_target];

_timeOut = time;

waitUntil {missionNameSpace getVariable ["vlsMissile",objNull] != objNull || time - _timeout > 120};

if (isNull (missionNameSpace getVariable ["vlsMissile",objNull])) exitWith {
	["All units be advised: Critical Launch Platform failure. VLS Strike was aborted." ,"msg_vlsAbortedLaunch",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
	_vlsObj disableAI "FIREWEAPON";
	_vlsObj setVehicleReceiveRemoteTargets false;
	deleteVehicle _target;
	deleteMarker _vlsMrk;
	if (_ammoID == 1) then {
		missionNameSpace setVariable ["vlsClusterRounds",(missionNameSpace getVariable "vlsClusterRounds") + 1,true];
	} else {
		missionNameSpace setVariable ["vlsHERounds",(missionNameSpace getVariable "vlsHERounds") + 1,true];
	};
	missionNameSpace setVariable ["vlsStatus",0,true];
};

if (_ammoID == 1) then {
	missionNameSpace setVariable ["vlsClusterRounds",(missionNameSpace getVariable "vlsClusterRounds") - 1,true];
} else {
	missionNameSpace setVariable ["vlsHERounds",(missionNameSpace getVariable "vlsHERounds") - 1,true];
};

_vlsObj disableAI "FIREWEAPON";

waitUntil { sleep 0.5; (missionNameSpace getVariable ["vlsMissile",objNull] distance2D _target < 1000 || getPos (missionNameSpace getVariable ["vlsMissile",objNull]) select 2 > 2000) };

_error = false;

if ((getPos (missionNameSpace getVariable ["vlsMissile",objNull])) select 2 > 2000) then {
	_error = true;
};

waitUntil {sleep 0.5; !alive (missionNameSpace getVariable ["vlsMissile",objNull]) || (missionNameSpace getVariable ["vlsMissile",objNull]) distance2D _target > 2000 || _error};

if (!alive (missionNameSpace getVariable ["vlsMissile",objNull]) && !_error) then {
	["All units be advised: Missile Impact.","msg_vlsMissileImpact",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
}
else {
	["All units be advised: Missile Guidance Error. Executing Selfdestruct.","msg_vlsSelfDestruct",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

	missionNameSpace getVariable ["vlsMissile",objNull] setDamage 1;
};

missionNameSpace setVariable ["vlsStatus",3,true];

sleep 5;

if ( (missionNameSpace getVariable "vlsHERounds") > 0 || (missionNameSpace getVariable "vlsClusterRounds") > 0 ) then {
	["We are preparing the Launch Platform for a new strike.","msg_vlsPrepareNew",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

	sleep (10 + getMissionConfigValue "vlsCooldown");

	["Be advised: VLS array is reloaded. Standing by for new coordinates." ,"msg_vlsAvailable",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
}
else {
	["Be advised: VLS is bingo ammo. No more missile strikes available." ,"msg_vlsEnd",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
};

_vlsObj setVehicleReceiveRemoteTargets false;

deleteVehicle _target;
missionNameSpace setVariable ["vlsMissile",objNull,true];
deleteMarker _vlsMrk;

private _left = (missionNameSpace getVariable ["vlsHERounds",0]) + (missionNameSpace getVariable ["vlsClusterRounds",0]);
missionNameSpace setVariable ["vlsStatus",[4,0] select (_left > 0),true];

/*
ammo_Missile_Cruise_01_Cluster
ammo_Missile_Cruise_01

weapon_VLS_01

"magazine_Missiles_Cruise_01_x18"
"magazine_Missiles_Cruise_01_Cluster_x18"

Reload Time Same Mag: 15
Reload Time Magazine: 2:19
*/
