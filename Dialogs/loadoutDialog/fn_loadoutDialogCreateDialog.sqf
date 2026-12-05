_display = "";

if (getMissionConfigValue "paperInterface" == "true") then {
	_display = createDialog ["loadoutDialogPaper"];
}
else {
	_display = createDialog ["loadoutDialogTablet"];
};
