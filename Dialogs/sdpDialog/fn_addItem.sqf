disableSerialization;

params ["_amount"];

_currBox = uiNamespace getVariable ["sdpBox",objNull];

if (_currBox isEqualTo objNull) exitWith {};

if ((loadAbs _currBox >= 1000) && (_amount > 0)) exitWith {
	playSound3D ["a3\missions_f_beta\data\sounds\firing_drills\drill_start.wss",player];
};

_item = "";
_display = findDisplay 99100;

_ctrlArsenalLB = _display displayCtrl 104;
_ctrlInventoryLB = _display displayCtrl 108;

if ((lbCurSel _ctrlArsenalLB) > -1) then {
	_item = _ctrlArsenalLB lbData (lbCurSel _ctrlArsenalLB);
}
else {
	_item = _ctrlInventoryLB lbData (lbCurSel _ctrlInventoryLB);
};

if (([configFile >> "CfgVehicles" >> _item, "isbackpack",0] call BIS_fnc_returnConfigEntry) == 1) then {
	_currBox addBackpackCargoGlobal [_item, _amount];
}
else {
	_currBox addItemCargoGlobal [_item, _amount];
};


call sdpDialog_fnc_updateInventory;
