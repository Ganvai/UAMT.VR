_display = "";

if (getMissionConfigValue "paperInterface" == "true") then {
	_display = createDialog ["baseMenuDialogPaper"];
}
else {
	_display = createDialog ["baseMenuDialogTablet"];
};

if (getMissionConfigValue "allowArmory" == "false") then {
	_ctrlButton = _display displayCtrl 101;
	_ctrlButton ctrlEnable false;
	_ctrlButton ctrlSetText "Arsenal (not available)";
};

if (getMissionConfigValue "allowLoadouts" == "false") then {
	_ctrlButton = _display displayCtrl 102;
	_ctrlButton ctrlEnable false;
	_ctrlButton ctrlSetText "Loadouts (not available)";
};

if (getMissionConfigValue "allowTeleport" == "false") then {
	_ctrlButton = _display displayCtrl 103;
	_ctrlButton ctrlEnable false;
	_ctrlButton ctrlSetText "Teleport (not available)";
};
