if (missionNameSpace getVariable ["hfsStatus",0] > 1) exitWith {
	switch (missionNameSpace getVariable ["hfsStatus",0]) do {
		case 2 : {["Heli Fire Support not available. Heli Fire Support deployed.", "Error"] spawn BIS_fnc_guiMessage;};
		case 3 : {["Heli Fire Support not available. Refuelling and rearming Helicopters for new strike.", "Error"] spawn BIS_fnc_guiMessage;};
	};
};

[] spawn {
	sleep 1;

	if (isNull (findDisplay 99004)) exitWith {
		hint "Error when calling Terminal"; 
		deleteMarkerLocal (player getVariable ["hfsMrkLocal",""]);
		deleteMarkerLocal (player getVariable ["hfsDirMrkLocal",""]);
		onMapSingleClick "";
	};
};

_display = "";
_map = "";

if (getMissionConfigValue "paperInterface" == "true") then {
	_display = createDialog ["hfsDialogPaper"];
	_map = _display ctrlCreate ["RscMapControl", -1];
	_map ctrlMapSetPosition [safeZoneX + safeZoneW * 0.496,safeZoneY + safeZoneH * 0.142,safeZoneW * 0.343,safeZoneH * 0.705];

}
else {
	_display = createDialog ["hfsDialogTablet"];
	_map = _display ctrlCreate ["RscMapControl", -1];
	_map ctrlMapSetPosition [safeZoneX + safeZoneW * 0.232,safeZoneY + safeZoneH * 0.253,safeZoneW * 0.533,safeZoneH * 0.464];
};

_hfsCountLocal = (missionNameSpace getVariable ["hfsCount",0]) + 1;

_hfsMrkLocal = format ["hfsMrkLocal %1 %2",clientowner,_hfsCountLocal];
player setVariable ["hfsMrkLocal",_hfsMrkLocal];

_hfsMrkLocalText = format ["Heli Target %1",_hfsCountLocal];

createMarkerLocal [_hfsMrkLocal,[0,0,0]];
_hfsMrkLocal setMarkerAlphaLocal 0;
_hfsMrkLocal setMarkerTypeLocal "mil_destroy_noShadow";
_hfsMrkLocal setMarkerTextLocal _hfsMrkLocalText;

_hfsDirMrkLocal = format ["hfsDirMrkLocal %1 %2",clientowner,_hfsCountLocal];
player setVariable ["hfsDirMrkLocal",_hfsDirMrkLocal];

_hfsDirMrkLocalText = format ["Heli Approach Vector %1",_hfsCountLocal];

createMarkerLocal [_hfsDirMrkLocal,[0,0,0]];
_hfsDirMrkLocal setMarkerAlphaLocal 0;
_hfsDirMrkLocal setMarkerTypeLocal "mil_arrow_noShadow";
_hfsDirMrkLocal setMarkerTextLocal _hfsDirMrkLocalText;

private _ctrlList = _display displayCtrl 9900401;
{
	private _hfsClassName = _x select 0;
	private _hfsCount = _x select 1;
	private _hfsCalls = _x select 2;

	if (_hfsCount > 0 && _hfsCalls > 0) then {
		private _hfsName = getText (configFile >> "CfgVehicles" >> _hfsClassName >> "displayName");
		private _hfsMenuName = format ["%1 %2 (%3 left)",_hfsCount,_hfsName,_hfsCalls];

		private _lbIdx = _ctrlList lbAdd _hfsMenuName;
		_ctrlList lbSetValue [_lbIdx,_forEachIndex];
	};
}forEach (missionNameSpace getVariable ["hfsArray",[]]);

_ctrlList lbSetCurSel 0;

[_display displayCtrl 9900403,_hfsMrkLocal,_hfsDirMrkLocal] onMapSingleClick {
	params ["_ctrl","_hfsMrkLocal","_hfsDirMrkLocal"];

	private _blocked = false;
	{ if (_pos inArea _x) exitWith {_blocked = true}; } forEach (getMissionConfigValue "hfsNoFireZones");
	if (_blocked) exitWith {["Target is in No Fire Zone!", "Error"] call BIS_fnc_guiMessage;};

	_hfsMrkLocal setMarkerPosLocal _pos;
	_hfsMrkLocal setMarkerAlphaLocal 1;
	_hfsDirMrkLocal setMarkerAlphaLocal 1;

	_dir = sliderPosition _ctrl;
	_hfsDirMrkLocal setMarkerPosLocal (_pos getPos [500,_dir]);
	_hfsDirMrkLocal setMarkerDirLocal (_dir + 180);
};
