//--------------------------------------------------------------------------------------------------------------------------
// Closes the HALO setup dialog and removes the local markers of the player.
//--------------------------------------------------------------------------------------------------------------------------

closeDialog 0;
onMapSingleClick "";

deleteMarkerLocal (player getVariable ["insHaloMrkLocal",""]);
deleteMarkerLocal (player getVariable ["insHALODirMrkLocal",""]);
