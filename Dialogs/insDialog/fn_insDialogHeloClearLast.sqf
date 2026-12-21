//--------------------------------------------------------------------------------------------------------------------------
// Removes the last waypoint of the helicopter currently selected in the insertion dialog.
//--------------------------------------------------------------------------------------------------------------------------

private _display = findDisplay 99104;

private _heloIndex = lbCurSel (_display displayCtrl 9910401);

private _heloArray = player getVariable ["insHeloArray",[]];

if (_heloIndex < 0 || {_heloIndex >= count _heloArray}) exitWith {};

private _waypoints = ((_heloArray select _heloIndex) select 2);

private _wpLast = (count _waypoints) - 1;

// No waypoint left to remove
if (_wpLast < 0) exitWith {};

deleteMarkerLocal (_waypoints select _wpLast);

_waypoints deleteAt _wpLast;

(_heloArray select _heloIndex) set [2,_waypoints];

player setVariable ["insHeloArray",_heloArray];
