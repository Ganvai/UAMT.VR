/*	
	by SmartGun
		
 	Description:	
	get items from CfgLoadouts and / or CfgFactionEquipment
	convert Items, Magazines and Weapons into correct format for use in unitLoadoutArray 
	
 	Parameters:
		_this select 0: unitLoadout	(STRING) 	-> Name of Loadout; -> "loadout" variable in player init = Loadout Class in CfgLoadouts
		_this select 1: entry		(STRING) 	-> Name of Entry in CfgLoadouts / CfgFactionEquipment
		_this select 2: defaultRet	(ANY) 		-> Default value for reading the config entry (use [] for item lists)
			
	Return values:
	array of Items / Magazines / Weapons (empty array if nothing was found)
*/
params ["_unitLoadOut","_value","_default"];

private _ret = []; // return array

// Collect all Classnames from CfgFactionEquipment
private _cfgNames = [];
private _configArr = configProperties [missionConfigFile >> "CfgfactionEquipment"];

{
	_cfgNames pushback (configName _x);
}forEach _configArr;

// Get all Items from the CFGLoadout entry
private _cfgEntry = ([missionConfigFile >> "CfgLoadouts" >> _unitLoadOut, _value, _default] call BIS_fnc_returnConfigEntry);

// Entry is not an array (e.g. a single string) -> nothing to collect
if !(_cfgEntry isEqualType []) exitWith { _ret };

// Loop over all returned Items
{
	// Check if entry is a string and its not empty
	if (_x isEqualType "") then {

		private _cfgPath = missionConfigFile >> "CfgFactionEquipment" >> _x;

		if (isArray _cfgPath || {isText _cfgPath}) then {
			// Placeholder from CfgFactionEquipment: a list of items or a single class name
			private _cfgFaction = ([missionConfigFile >> "CfgFactionEquipment", _x, _default] call BIS_fnc_returnConfigEntry);

			if (_cfgFaction isEqualType []) then {
				_ret append _cfgFaction;
			}
			else {
				if (_cfgFaction != "") then {
					_ret pushBack _cfgFaction;
				};
			};
		}
		else {
			// _x is a String that is not "" and not in CfgFactionEquipment so it must be a regular Item-Class
			// Add that Item to return array
			if (_x != "") then {
				_ret pushBack _x;
			};
		};
	};

	// entry is array -> add it
	if (_x isEqualType []) then {
		_ret pushBack _x;
	};
} forEach _cfgEntry;

// check for magazine & Explosives
{
	private _type = (_x call BIS_fnc_itemType)#0;
	
	// check for Magazine & Explosives
	if ( (_type in ["Magazine","Mine"]) && ((count _x) < 3) ) then {
		// convert to Magazine-Array format by adding 3rd element	
		_x pushBack 1;
	};
	
	// check for Weapon
	if ( (_type in ["Weapon"]) && ((count _x) < 3) ) then {	
		// convert to Weapon-Array format
		_ret set [_forEachIndex, [[_x#0,"","","",[],[],""],_x#1]];		
	};
	
} forEach _ret;

_ret;
