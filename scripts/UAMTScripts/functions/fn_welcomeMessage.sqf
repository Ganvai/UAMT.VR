//------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------
//
//				Welcome Message
//
// Creates a Welcome Message with every important Information for the players
// at the beginning of the mission.
// Gathers all available Features and explains what they can do
//
// Called in initPlayerLocal.sqf if welcomeMessage is enabled in the config.
// Needs to run scheduled (BIS_fnc_guiMessage is spawned at the end).
//
//------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------
if (!hasInterface) exitWith {};

// Mission name, falls back to the briefing name when no onLoadName is set
private _missionName = getMissionConfigValue ["onLoadName", ""];
if (_missionName isEqualTo "") then {
	_missionName = briefingName;
};

private _messageHeadline = format ["<t size='1.2'>Welcome to the Mission: %1</t><br/><br/>", _missionName];

// All functions of the Base Menu that are available in this mission
private _availableFeatures = [];

if (getMissionConfigValue "allowTeleport" == "true") then {
	_availableFeatures pushBack "Teleport - Here you can teleport to any Playergroup on the Battlefield";
};

_availableFeatures pushBack "Reset Loadout - If you changed anything in your loadout you can reset it here.";

if (getMissionConfigValue "allowArmory" == "true") then {
	_availableFeatures pushBack "Armory - ACE Arsenal to customise your Equipment. The equipment is limited to your role";
};

if (getMissionConfigValue "allowLoadouts" == "true") then {
	_availableFeatures pushBack "Loadouts - Here you can change your role. Be aware that some roles have special features.";
};

private _message = "<t size='1.1' underline='1'>Base-Menu:</t><br/>";

if (getMissionConfigValue "missionstartedfeat" == "true") then {
	if !(missionNamespace getVariable ["missionStarted", false]) then {
		_message = _message + "The Mission has not yet started. As long as it has not started, you have access to the Base Menu via ACE Selfinteraction (STRG+WIN) everywhere.<br/>As soon as the Mission has started, you can only access the Base Menu when you are in the Base, near your Spawn Point.<br/>";
	}
	else {
		_message = _message + "The Mission has already started. You have access to the Base Menu via ACE Selfinteraction (STRG+WIN) in the area around your spawn point.<br/>";
	};
}
else {
	_message = _message + "You have access to the Base Menu via ACE Selfinteraction (STRG+WIN) in the area around your spawn point.<br/>";
};

_message = _message + "<br/><t size='1.1' underline='1'>Base-Menu-Functions:</t><br/>";

{
	_message = _message + format ["%1. %2<br/>", _forEachIndex + 1, _x];
} forEach _availableFeatures;

// Weapon Proficiency: the weapons of the loadout are the proficient weapons (profWeapons is set when the loadout is applied)
if (getMissionConfigValue "weaponProficiency" == "true") then {
	private _weaponNames = [];

	{
		// profWeapons also holds magazines and empty entries, only real weapon classes are used
		if (_x isEqualType "" && {_x != ""} && {isClass (configFile >> "CfgWeapons" >> _x)}) then {
			_weaponNames pushBackUnique getText (configFile >> "CfgWeapons" >> _x >> "displayName");
		};
	} forEach (player getVariable ["profWeapons", []]);

	if (count _weaponNames > 0) then {
		_message = _message + "<br/><t size='1.1' underline='1'>Weapon Proficiency:</t><br/>This Mission features Weapon Proficiency. This means you have better stats (less recoil and sway) when using the weapons of your role.<br/><br/>Your role is proficient with:<br/>";

		{
			_message = _message + format ["- %1<br/>", _x];
		} forEach _weaponNames;

		_message = _message + "<br/>";
	};
};

_message = _message + "To learn more about all Custom-Features in this Mission, open the Map and go to UAMT Manual.";

[_messageHeadline + _message] spawn BIS_fnc_guiMessage;
