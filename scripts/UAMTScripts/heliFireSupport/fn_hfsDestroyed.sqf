if (!isServer) exitWith {};

params ["_hfsIndex","_side",["_player",objNull]];

_hfsArray = missionNameSpace getVariable ["hfsArray",[]];

["All Units: Helicopters were destroyed.","msg_hfsDestroyed",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

if (getMissionConfigValue "hfsRespawn" == "true") then {

	missionNameSpace setVariable ["hfsStatus",3,true];

	private _cooldown = (getMissionConfigValue "hfsCooldown") + (getMissionConfigValue "hfsPenalty");
	private _cooldownMin = ceil (_cooldown / 60);

	[format ["We will prepare a new Element. ETA: %1 min.",_cooldownMin],"msg_hfsPrepareNew",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];

	sleep 3;
	sleep _cooldown;

	private _any = _hfsArray findIf {(_x select 1) > 0 && (_x select 2) > 0} > -1;
	missionNameSpace setVariable ["hfsStatus",[4,0] select _any,true];

	if (_any) then {
		["All Units be advised: Helicopters are standing by for firesupport.","msg_hfsAvailable",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
	}
	else {
		["No rotary wing elements remaining. Helicopter firesupport not available.","msg_hfsEnd",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
	};
}
else {
	private _hfsStillAvailable = _hfsArray findIf {(_x select 1) > 0 && (_x select 2) > 0} > -1;

	missionNameSpace setVariable ["hfsArray",_hfsArray,true];
	missionNameSpace setVariable ["hfsStatus",[4,0] select _hfsStillAvailable,true];

	if (_hfsStillAvailable) then {
		["Remaining Helicopters are on standby.","msg_hfsRemainingStandBy",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
	}
	else {
		["No rotary wing elements remaining. Helicopter firesupport not available.","msg_hfsEnd",_side,_player] remoteExec ["UAMT_fnc_supportMessage",2];
	};
};
