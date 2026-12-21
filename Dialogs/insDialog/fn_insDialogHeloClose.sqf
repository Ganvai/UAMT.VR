//--------------------------------------------------------------------------------------------------------------------------
// Closes the helicopter setup dialog and removes all local waypoint markers of the player.
//--------------------------------------------------------------------------------------------------------------------------

closeDialog 0;
onMapSingleClick "";

{
	{
		deleteMarkerLocal _x;
	} forEach (_x select 2);
} forEach (player getVariable ["insHeloArray",[]]);

player setVariable ["insHeloArray",[]];
