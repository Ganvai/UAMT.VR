disableSerialization;

_display = findDisplay 99100;

_ctrlBox = _display displayCtrl 105;

_currBox = uiNamespace getVariable ["sdpBox",objNull];

_items = [];

if (_currBox isNotEqualTo objNull) then {
	deleteVehicle _currBox;
};

_currBox = "Box_NATO_Equip_F" createVehicle [0,0,(-100 + (random 50))];

clearWeaponCargoGlobal _currBox; 
clearMagazineCargoGlobal _currBox;
clearItemCargoGlobal _currBox;
clearBackpackCargoGlobal _currBox;

uiNamespace setVariable ["sdpBox",_currBox];
