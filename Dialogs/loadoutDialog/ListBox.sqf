// fill listbox with roles
// roles are defined in CfgFactionEquipment.hpp -> CfgRoles
_display = findDisplay 98003; //1234 = Idd of my Project
_listbox = _display displayCtrl 100; //100 = Idc of my ListBox

_accessLvl = player getVariable ["loadoutAccess",0];
_groupID = groupID group player;

_masterAccess = getMissionConfigValue "fullLoadouts";

_roles = [missionConfigFile >> "CfgRoles" >> "roles"] call BIS_fnc_returnConfigEntry;
{
    _roleAccessLvl = _x select 2;
    _roleGroups = _x select 3;
    if ( (_accessLvl >= _roleAccessLvl && _groupID in _roleGroups) || _groupID in _masterAccess || (vehicleVarName player) in _masterAccess || "ALL" in _roleGroups) then {
        _index = _listbox lbAdd (_x select 0);
        _listBox lbSetData [_index,_x Select 1];
    };

} forEach _roles;
