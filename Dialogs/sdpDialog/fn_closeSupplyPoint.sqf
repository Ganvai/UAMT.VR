_currBox = uiNamespace getVariable ["sdpBox",objNull];

deleteVehicle _currBox;

uiNamespace setVariable ["sdpBox",objNull];

closeDialog 0;
