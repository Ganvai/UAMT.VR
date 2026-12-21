//--------------------------------------------------------------------------------------------------------------------------
// Removes all waypoints of the helicopter currently selected in the insertion dialog.
//--------------------------------------------------------------------------------------------------------------------------

private _display = findDisplay 99104;

private _heloIndex = lbCurSel (_display displayCtrl 9910401);

private _heloArray = player getVariable ["insHeloArray",[]];

if (_heloIndex < 0 || {_heloIndex >= count _heloArray}) exitWith {};

{
	deleteMarkerLocal _x;
} forEach ((_heloArray select _heloIndex) select 2);

(_heloArray select _heloIndex) set [2,[]];

player setVariable ["insHeloArray",_heloArray];
