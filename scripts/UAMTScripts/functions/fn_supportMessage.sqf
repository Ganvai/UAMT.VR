params ["_textMsg","_audioFile","_side",["_player",""],["_specialTargets",false]];

_control = getMissionConfigValue ("supportControlName");
_audio = getMissionConfigValue ("supportMessageAudio");
_list = getMissionConfigValue ("supportMessageList");
_targets = [];

if (getMissionConfigValue "supportMessages" isEqualTo "false") exitWith {};

switch _audio do {
    case "generic" : {_audioFile = "Radio"};
    case "vibration" : {_audiofile = "OMPhoneRingSMS"};
    case "silent" : {_audioFile = ""};
    default {};
};

if !(_specialTargets) then {
    if (_list isEqualTo "ALL") then {
        _targets = 0;
    }
    else {
        if (_list isEqualTo "ACCESS") then {
            {
                _forEachPlayer = _x;
                if (((getMissionConfigValue "supportAccess") findIf {_x == vehicleVarName _forEachPlayer;} > -1) || ((getMissionConfigValue "supportAccess") findIf {_x == groupID group _forEachPlayer;} > -1) || ((getMissionConfigValue "supportAccess") findIf {_x == _forEachPlayer getVariable "loadout";} > -1)) then {
                    _targets pushback _forEachPlayer;
                };
            }forEach allPlayers;
        }
        else {
            _targets = _player;
        };
    };
}
else {
    _targets = _player
};


[_textMsg,_control,_audioFile,_side,0.5,"ffffff","PLAIN DOWN",true,_targets] remoteExec ["UAMT_fnc_quickMsg",2];
