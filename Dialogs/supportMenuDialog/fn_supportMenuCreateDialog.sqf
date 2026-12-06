disableSerialization;
_display = "";

if (getMissionConfigValue "paperInterface" == "true") then {
	_display = createDialog ["supportMenuDialogPaper"];
}
else {
	_display = createDialog ["supportMenuDialogTablet"];
};


// Supply Drop Button Handling

if (getMissionConfigValue "supplyDropFeature" == "false") then {
	_ctrlButton = displayCtrl 101;
	_ctrlText = displayCtrl 201;

	_ctrlButton ctrlEnable false;
	_ctrlText ctrlSetText "not available";
}
else {
	_ctrlButton = displayCtrl 101;
	_ctrlText = displayCtrl 201;

	_status = "";
	switch (missionNameSpace getVariable ["supplyDropStatus",0]) do {
		case 0 : {_status = "Standing By"; _ctrlButton ctrlEnable true;};
		case 1 : {_status = "Call in Progress"; _ctrlButton ctrlEnable false;};
		case 2 : {_status = "in Progress"; _ctrlButton ctrlEnable false;};
		case 3 : {_status = "Preparing new Supply Drop"; _ctrlButton ctrlEnable false;};
		default {_status = "not available"; _ctrlButton ctrlEnable false;};
	};

	_msg = format ["%1 - Remaining: %2",_status,((getMissionConfigValue "supplyDropMax") - (missionNameSpace getVariable ["supplyDropCount",0]))];

	_ctrlText ctrlSetText _msg;
};


// Helicopter Transport

if (getMissionConfigValue "chtFeature" == "false") then {
	_ctrlButton = displayCtrl 103;
	_ctrlText = displayCtrl 203;

	_ctrlButton ctrlEnable false;
	_ctrlText ctrlSetText "not available";
}
else {
	_ctrlText = displayCtrl 203;

	_count = count (getMissionConfigValue "chtHelis");
	_ctrlText ctrlSetText format ["Standing By - Elements: %1",_count];
};


// Artillery

if (getMissionConfigValue "artiFeature" == "false") then {
	_ctrlButton = displayCtrl 105;
	_ctrlText = displayCtrl 205;

	_ctrlButton ctrlEnable false;
	_ctrlText ctrlSetText "not available";
}
else {
	_ctrlButton = displayCtrl 105;
	_ctrlText = displayCtrl 205;

	_status = "";

	switch (missionNameSpace getVariable ["artiStatus",4]) do {
		case 0 : {_status = "Standing By"; _ctrlButton ctrlEnable true;};
		case 1 : {_status = "Call in Progress"; _ctrlButton ctrlEnable false;};
		case 2 : {_status = "Executing Strike"; _ctrlButton ctrlEnable false;};
		case 3 : {_status = "Preparing new Strike"; _ctrlButton ctrlEnable false;};
		default {_status = "not available"; _ctrlButton ctrlEnable false;};
	};

	_count = count (missionNameSpace getVariable ["fullArti",[]]);
	_calls = 0;
	{
		_array = _x select 2;
		{
			_calls = _calls + (_x select 2);
		}forEach _array;
	}forEach (missionNameSpace getVariable ["fullArti",[]]);

	_ctrlText ctrlSetText format ["%1 - Elements: %2 | Rounds: %3",_status,_count,_calls];
};


// VLS

if (getMissionConfigValue "vlsFeature" == "false") then {
	_ctrlButton = displayCtrl 108;
	_ctrlText = displayCtrl 208;

	_ctrlButton ctrlEnable false;
	_ctrlText ctrlSetText "not available";
}
else {
	_ctrlButton = displayCtrl 108;
	_ctrlText = displayCtrl 208;

	_status = "";
	switch (missionNameSpace getVariable ["vlsStatus",4]) do {
		case 0 : {_status = "Standing By"; _ctrlButton ctrlEnable true;};
		case 1 : {_status = "Call in Progress"; _ctrlButton ctrlEnable false;};
		case 2 : {_status = "Executing Strike"; _ctrlButton ctrlEnable false;};
		case 3 : {_status = "Preparing new Strike"; _ctrlButton ctrlEnable false;};
		case 4 : {_status = "not available"; _ctrlButton ctrlEnable false;};
		default {_status = "not available"; _ctrlButton ctrlEnable false;};
	};

	_ctrlText ctrlSetText format ["%1 - HE Missiles: %2 | Cluster: %3",_status,missionNameSpace getVariable ["vlsHERounds",0],missionNameSpace getVariable ["vlsClusterRounds",0]];
};


// CAS Fixed Wing

if (getMissionConfigValue "casFeature" == "false") then {
	_ctrlButton = displayCtrl 106;
	_ctrlText = displayCtrl 206;

	_ctrlButton ctrlEnable false;
	_ctrlText ctrlSetText "not available";
}
else {
	_ctrlButton = displayCtrl 106;
	_ctrlText = displayCtrl 206;

	_status = "";
	switch (missionNameSpace getVariable ["casStatus",4]) do {
		case 0 : {_status = "Standing By"; _ctrlButton ctrlEnable true;};
		case 1 : {_status = "Call in Progress"; _ctrlButton ctrlEnable false;};
		case 2 : {_status = "Executing Strike"; _ctrlButton ctrlEnable false;};
		case 3 : {_status = "Preparing new Strike"; _ctrlButton ctrlEnable false;};
		case 4 : {_status = "not available"; _ctrlButton ctrlEnable false;};
		default {_status = "not available"; _ctrlButton ctrlEnable false;};
	};

	_ctrlText ctrlSetText format ["%1 - Gun-Runs: %2 | Missiles: %3 | Bombs: %4",_status,missionNameSpace getVariable ["casMGruns",0],missionNameSpace getVariable ["casMisRuns",0],missionNameSpace getVariable ["casBombRuns",0]];
};


// CAS Rotary

if (getMissionConfigValue "hfsFeature" == "false") then {
	_ctrlButton = displayCtrl 109;
	_ctrlText = displayCtrl 209;

	_ctrlButton ctrlEnable false;
	_ctrlText ctrlSetText "not available";
}
else {
	_ctrlButton = displayCtrl 109;
	_ctrlText = displayCtrl 209;

	_status = "";
	switch (missionNameSpace getVariable ["hfsStatus",4]) do {
		case 0 : {_status = "Standing By"; _ctrlButton ctrlEnable true;};
		case 1 : {_status = "Call in Progress"; _ctrlButton ctrlEnable false;};
		case 2 : {_status = "Executing Strike"; _ctrlButton ctrlEnable false;};
		case 3 : {_status = "Preparing new Strike"; _ctrlButton ctrlEnable false;};
		case 4 : {_status = "not available"; _ctrlButton ctrlEnable false;};
		default {_status = "not available"; _ctrlButton ctrlEnable false;};
	};

	_count = count (missionNameSpace getVariable ["hfsArray",[]]);
	_calls = 0;

	{
		_calls = _calls + (_x select 2);
	}forEach (missionNameSpace getVariable ["hfsArray",[]]);


	_ctrlText ctrlSetText (format ["%1 - Elements: %2 | Remaining: %3",_status,_count,_calls]);
};
