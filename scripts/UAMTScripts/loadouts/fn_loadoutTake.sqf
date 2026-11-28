/*	
	by SmartGun
		
 	Description:	
	this function is spawned by loadout dialog when player takes new loadout	
	
 	Paramameters:	
	-none
	
	Return values:
	-none
	
	example:
	[] spawn UAMTlo_fnc_loadoutTake;
*/
private _index = lbCurSel 100;

private _roleClass = lbData [100,_index];
private _roleName = lbText [100,_index];

closeDialog 0;

// show message
private _txt = format ["Equipping Loadout: %1", _roleName];
titleText [_txt, "BLACK", 0.3];
removeallWeapons player;
sleep 2;

// apply selected loadout
player setVariable ["loadout", _roleClass];
private _loadoutArr = [_roleClass] call UAMTlo_fnc_loadoutCreate;
[player,_loadoutArr] spawn UAMTlo_fnc_loadoutApply;

sleep 1;
titleText ["", "BLACK IN", 2];
