params ["_itemArray","_role"];

// cTab
if (isClass(configFile >> "cfgPatches" >> "cTab") ) then {
    _replaceTerminal = ( [missionConfigFile >> "CfgLoadouts" >> _role >> "terminal",""] call BIS_fnc_returnConfigEntry );
    _itemArray = _itemArray - _replaceTerminal;
    _itemArray pushback ([missionConfigFile >> "CfgLoadouts"  >> _role >> "terminalCTab",""] call BIS_fnc_returnConfigEntry);
};

// TFAR
if (isClass(configFile >> "cfgPatches" >> "task_force_radio")) then {
    _replaceTerminal = ( [missionConfigFile >> "CfgLoadouts" >> _role >> "radio",""] call BIS_fnc_returnConfigEntry );
    _itemArray = _itemArray - _replaceTerminal;
    _itemArray pushback ([missionConfigFile >> "CfgLoadouts"  >> _role >> "radioTFAR",""] call BIS_fnc_returnConfigEntry);

    _itemArray pushback ( [missionConfigFile >> "CfgLoadouts" >> _role >> "longrangeTFAR",""] call BIS_fnc_returnConfigEntry );
};

// ACRE
if (isClass(configFile >> "cfgPatches" >> "acre_main")) then {
    _replaceTerminal = ( [missionConfigFile >> "CfgLoadouts" >> _role >> "radio",""] call BIS_fnc_returnConfigEntry );
    _itemArray = _itemArray - _replaceTerminal;
    _itemArray pushback ([missionConfigFile >> "CfgLoadouts"  >> _role >> "radioACRE",""] call BIS_fnc_returnConfigEntry);

    _itemArray pushback ( [missionConfigFile >> "CfgLoadouts" >> _role >> "longrangeACRE",""] call BIS_fnc_returnConfigEntry );
};

_itemArray = flatten _itemArray;
_itemArray = _itemArray arrayIntersect _itemArray;
_itemArray = _itemArray - [""];
_itemArray;
