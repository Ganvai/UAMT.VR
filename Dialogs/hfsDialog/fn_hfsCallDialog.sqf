params ["_heliIndex","_dir"];

_hfsTargetPos = getMarkerPos (player getVariable ["hfsMrkLocal",""]);

if (_hfsTargetPos isEqualTo [0,0,0]) exitWith{
	["No Target position set!", "Error"] call BIS_fnc_guiMessage;
};

private _el = (missionNameSpace getVariable ["hfsArray",[]]) param [_heliIndex,[]];
if (count _el < 3 || {(_el select 1) <= 0} || {(_el select 2) <= 0}) exitWith {
	["No helicopters of this type left. Select another element.", "Error"] call BIS_fnc_guiMessage;
};

private _blocked = false;
{ if (_hfsTargetPos inArea _x) exitWith {_blocked = true}; } forEach (getMissionConfigValue "hfsNoFireZones");
if (_blocked) exitWith {
	["Target is in No Fire Zone!", "Error"] call BIS_fnc_guiMessage;
};

_result = false;
private _result = ["You are sending Helicopter Fire Support to the designated coordinates. Do you confirm?", "Confirm Helicopter Firesupport?", true, true] call BIS_fnc_guiMessage;

if (!_result) exitWith {};

onMapSingleClick "";
closeDialog 0;

_dir = _hfsTargetPos getDir (getMarkerPos (player getVariable ["hfsDirMrkLocal",""]));

deleteMarkerLocal (player getVariable ["hfsMrkLocal",""]);
deleteMarkerLocal (player getVariable ["hfsDirMrkLocal",""]);

[_hfsTargetPos,_dir, side player,_heliIndex,player,true] remoteExec ["UAMThfs_fnc_hfsExecute",2];
