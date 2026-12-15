params  ["_heliVeh","_heliIndex","_side","_player"];

deleteVehicleCrew _heliVeh;
_heliVeh setDamage 1;

_msg = "All personal be advised: Transport Helicopter was destroyed.";
[_msg,"msg_transportDestroyed",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];

sleep 4;

if (getMissionConfigValue "chtRespawn" > 0) then {

	_msg = "Preparing Helicopter for new transport request.";
	[_msg,"msg_transportRefuel",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];

	_sleepy = parseNumber getMissionConfigValue  "chtRespawn";
	sleep _sleepy;
	
	_heliTempArray = missionNameSpace getVariable "chtHeliArray";
	(_heliTempArray select _heliIndex) set [1,true];

	missionNameSpace setVariable ["chtHeliArray",_heliTempArray,true];

	_msg = "All personal be advised: Transport helicopter is fueled up and standing by.";
	[_msg,"msg_transportAvailable",_side,_heliPassengers,true] remoteExec ["UAMT_fnc_supportMessage",2];
};
