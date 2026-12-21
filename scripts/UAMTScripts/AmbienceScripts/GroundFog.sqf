//------------------------------------------------------------------
//------------------------------------------------------------------
//
//						Ground Fog
//
// Creates low hanging Fog Clouds near to the ground around the
// Player.
//
// _intensity NUMBER - Opacity of the Fog. Higher values make it
//						difficult to see through. Doesn't affect
//						AI, so be careful with that.
//
// example:
// handle = [0.005] execVM "scripts\UAMTscripts\AmbienceScripts\GroundFog.sqf";
//------------------------------------------------------------------
//------------------------------------------------------------------
if (!hasInterface) exitWith {};

params [["_intensity",0.002]];

waitUntil {!isNull player};
_pos = position vehicle player;
_ps = "#particlesource" createVehicleLocal _pos;
_ps setParticleParams [["A3\Data_F\ParticleEffects\Universal\universal.p3d" , 16, 12, 13, 0], "", "Billboard", 1, 10, [0, 0, -6], [0, 0, 0], 1, 1.275, 1, 0, [4], [[1, 1, 1, 0], [1, 1, 1, _intensity], [1, 1, 1, 0]], [1000], 1, 0, "", "",""];
_ps setParticleRandom [3, [40, 40, 0], [0, 0, 0], 2, 0.5, [0, 0, 0, 0.1], 0, 0];
_ps setParticleCircle [0.1, [0, 0, 0]];
_ps setDropInterval 0.01;

while {true} do {
	waitUntil {sleep 1; vehicle player == player};
	sleep 2;
	_ps setPos position vehicle player;
};
