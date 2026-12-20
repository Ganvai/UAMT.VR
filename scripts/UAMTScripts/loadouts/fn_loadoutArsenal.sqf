/*
	Armory

	In the armory players can put together their own loadout.

	After the arsenal is closed it is removed again. This is needed so that
	items are displayed correctly after a role change and no items of the
	previous role show up.
*/

// The arsenal can't be opened inside a vehicle -> exit
if (!(isNull objectParent player)) exitWith {
	titleText ["<t color='#e5991a' size='1.8'>Arsenal not available.<br/></t><t color='#ffffff' size='1.4'>Exit vehicle and try again.</t>", "PLAIN DOWN", 1, true, true];	
};

// Variable for Workflow
private _arsenalItems = [];

// Check if player has access to full arsenal

// Get the Config value
private _fullAccessArray = getMissionConfigValue "fullArmory";

// Check if full Arsenal or role limited
if ((groupID group player) in  _fullAccessArray || (vehicleVarName player) in _fullAccessArray) then {

	// Full Arsenal

	// Get All Roles from CfgFactionEquipment.sqf
	private _allRoles = [missionConfigFile >> "CfgRoles" >> "roles"] call BIS_fnc_returnConfigEntry;

	// Loop over all roles and get their full inventory from the config
	{
		// Select the loadout class from the Roles array ["DisplayName","className",AccessLevel,{"Group Affiliation"}]
		private _role = _x select 1;

		// Call function to get all Role Items
		_arsenalItems append ( [_role] call UAMTlo_fnc_loadoutGetAllRoleItems );
	}forEach _allRoles;

	_arsenalItems = _arsenalItems arrayIntersect _arsenalItems;
}
else {

	// Role limited

	// Get Player Role
	private _unitLoadOut = player getVariable ["loadout", "DefaultLoadout"];

	// Get All Items from players Role
	_arsenalItems = ( [_unitLoadOut] call UAMTlo_fnc_loadoutGetAllRoleItems );
};


//------------------------------------------------------------------
//------------------------------------------------------------------
//
//						Create Arsenal
//
//------------------------------------------------------------------
//------------------------------------------------------------------	

// Fill ACE Arsenal
[player, _arsenalItems, false] call ace_arsenal_fnc_addVirtualItems;

// Open ACE Arsenal
[player, player, false] call ace_arsenal_fnc_openBox;

// Message for Player which options are available
titleText ["<t color='#ffffff' size='2'>This is an ACE Arsenal. Don't forget to pack Ammo after changing a weapon!</t>", "PLAIN", 1, true, true];

UAMT_ARSENAL_DISPLAY_ID = ["ace_arsenal_displayClosed", { 
	[player, true, false] call ace_arsenal_fnc_removeVirtualItems;
	private _profWeaponsArr = [];
	_profWeaponsArr pushback (primaryWeapon player);
	_profWeaponsArr pushback ((primaryWeaponMagazine player) param [0,""]);
	_profWeaponsArr pushback (secondaryWeapon player);
	_profWeaponsArr pushback (secondaryWeaponMagazine player);
	_profWeaponsArr pushback (handgunWeapon player);
	_profWeaponsArr pushback (handgunMagazine player);
	player setVariable ["profWeapons",_profWeaponsArr,true];
	["ace_arsenal_displayClosed", UAMT_ARSENAL_DISPLAY_ID] call CBA_fnc_removeEventHandler; } ] call CBA_fnc_addEventHandler;
