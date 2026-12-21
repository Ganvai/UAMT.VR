//--------------------------------------------------------------------------------------------------------------------------
// Opens the helicopter setup dialog: fills the helicopter list and lets the player set waypoints by clicking on the map.
// The setup is stored locally in the variable insHeloArray of the player: [[vehicle, name, [waypoint markers]], ...]
//--------------------------------------------------------------------------------------------------------------------------

closeDialog 0;

if (missionNameSpace getVariable ["insertionActual",""] == "") then {

	private _display = "";
	private _map = "";

	if (getMissionConfigValue "paperInterface" == "true") then {
		_display = createDialog ["insDialogHeloPaper"];
		_map = _display ctrlCreate ["RscMapControl", -1];
		_map ctrlMapSetPosition [safeZoneX + safeZoneW * 0.496,safeZoneY + safeZoneH * 0.142,safeZoneW * 0.343,safeZoneH * 0.705];
	}
	else {
		_display = createDialog ["insDialogHelo"];
		_map = _display ctrlCreate ["RscMapControl", -1];
		_map ctrlMapSetPosition [safeZoneX + safeZoneW * 0.316,safeZoneY + safeZoneH * 0.333,safeZoneW * 0.369,safeZoneH * 0.368];
	};

	private _insHeloArray = [];
	{
		private _heliObject = missionNameSpace getVariable [_x,objNull];

		private _heliClass = typeOf _heliObject;

		private _heliName = getText (configFile >> "CfgVehicles" >> _heliClass >> "displayName");

		private _heliEntry = format ["%1 - %2",_heliName,(_forEachIndex + 1)];

		private _index = _display displayCtrl 9910401 lbAdd _heliEntry;

		_display displayCtrl 9910401 lbSetValue [_index, _forEachIndex];

		_insHeloArray pushBack [_heliObject,_heliEntry,[]];
	} forEach (getMissionConfigValue "insHeloVeh");

	_display displayCtrl 9910401 lbSetCurSel 0;

	player setVariable ["insHeloArray",_insHeloArray];

	[_display] onMapSingleClick {
		params ["_display"];

		private _index = lbCurSel (_display displayCtrl 9910401);

		private _insHeloArray = player getVariable ["insHeloArray",[]];

		// No helicopter selected
		if (_index < 0 || {_index >= count _insHeloArray}) exitWith {};

		private _wpNumber = count ((_insHeloArray select _index) select 2);

		private _markerName = format ["%1 Heli %2 - WP %3",clientowner,(_index + 1),(_wpNumber + 1)];
		private _markerText = format ["Heli %1 - WP %2",(_index + 1),(_wpNumber + 1)];

		createMarkerLocal [_markerName,_pos];
		_markerName setMarkerTypeLocal "mil_dot_noShadow";
		_markerName setMarkerTextLocal _markerText;

		((_insHeloArray select _index) select 2) pushBack _markerName;

		player setVariable ["insHeloArray",_insHeloArray];
	};
}
else {
	["An Insertion Method was already setup. Coordinate with your Team and avoid multiple Insertion requests!", "Error"] spawn BIS_fnc_guiMessage;
};
