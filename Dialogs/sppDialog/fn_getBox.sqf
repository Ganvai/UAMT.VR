_currBox = uiNamespace getVariable ["sppBox",objNull];
_display = findDisplay 99100;
_point = uiNamespace getVariable "SupplyPoint";
_dis = uiNamespace getVariable "sppDis";
_dir = uiNamespace getVariable "sppDir";
uiNamespace setVariable ["sppBox",objNull];
_spPos = _point getRelPos [_dis,_dir];
_display closeDisplay 1;

private _name = "";

_name = ["Give a name to the crate in Ace.","Name Cargo Crate","Get Supply Crate", "Supply Box"] call UAMTTextInput_fnc_textInputDialog;

// Empty name: use the default name
if (_name isEqualTo "") then {_name = "Supply Box"};

_currBox setVariable ["ace_cargo_customName", _name, true];

_currBox setPos [_spPos select 0, _spPos select 1, 1];
playSound3D ["a3\sounds_f\vehicles\noises\Turn_in_out.wss",_currBox];
