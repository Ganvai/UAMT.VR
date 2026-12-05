_display = "";

if (getMissionConfigValue "paperInterface" == "true") then {
	_display = createDialog ["teleportDialogPaper"];
}
else {
	_display = createDialog ["teleportDialogTablet"];
};
