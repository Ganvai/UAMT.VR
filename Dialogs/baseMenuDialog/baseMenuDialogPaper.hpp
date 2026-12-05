class baseMenuDialogPaper
{
	idd = 98002;
	onLoad = "";

	class ControlsBackground
	{
		class Background
		{
			type = 0;
			idc = 0;
			x = safeZoneX + safeZoneW * 0.044;
			y = safeZoneY + safeZoneH * 0;
			w = safeZoneW * 1;
			h = safeZoneH * 1;
			style = 48;
			text = "Dialogs\ClipboardInterface.paa";
			colorBackground[] = {0.75,0.75,0.75,1};
			colorText[] = {0.75,0.75,0.75,1};
			font = "PuristaMedium";
			sizeEx = "0.04 / (getResolution select 5)";
		};

		class TitleLine
		{
			type = 0;
			idc = 0;
			x = safeZoneX + safeZoneW * 0.4;
			y = safeZoneY + safeZoneH * 0.22;
			w = safeZoneW * 0.2;
			h = safeZoneH * 0.025;
			style = 2;
			text = "Base Menu";
			colorBackground[] = {1,1,1,0};
			colorText[] = {0,0,0,1};
			font = "TahomaB";
			sizeEx = "0.03 / (getResolution select 5)";
		};

		class BottomLine
		{
			type = 0;
			idc = 0;
			x = safeZoneX + safeZoneW * 0.37;
			y = safeZoneY + safeZoneH * 0.77;
			w = safeZoneW * 0.26;
			h = safeZoneH * 0.003;
			style = 2;
			text = "";
			colorBackground[] = {0,0,0,1};
			colorText[] = {0,0,0,1};
			font = "TahomaB";
			sizeEx = "0.02 / (getResolution select 5)";
		};

		class headline
		{
			type = 0;
			idc = 0;
			x = safeZoneX + safeZoneW * 0.37;
			y = safeZoneY + safeZoneH * 0.25;
			w = safeZoneW * 0.26;
			h = safeZoneH * 0.0015;
			style = 2;
			text = "";
			colorBackground[] = {0,0,0,1};
			colorText[] = {0,0,0,1};
			font = "TahomaB";
			sizeEx = "0.02 / (getResolution select 5)";
		};

		class FrameButton1: RscFrame
		{
			type = 0;
			idc = 0;
			style = 160;
			text = "";
			x = safeZoneX + safeZoneW * 0.396;
			y = safeZoneY + safeZoneH * 0.295;
			w = safeZoneW * 0.208;
			h = safeZoneH * 0.11;
			colorBackground[] = {0,0,0,1};
			colorText[] = {0,0,0,1};
			font = "PuristaMedium";
			sizeEx = "0.02 / (getResolution select 5)";
		};

		class FrameButton2: FrameButton1
		{
			y = safeZoneY + safeZoneH * 0.445;
		};

		class FrameButton3: FrameButton1
		{
			y = safeZoneY + safeZoneH * 0.595;
		};
	};

	class Controls
	{
		class BtnArsenal
		{
			type = 1;
			idc = 101;
			x = safeZoneX + safeZoneW * 0.4;
			y = safeZoneY + safeZoneH * 0.3;
			w = safeZoneW * 0.2;
			h = safeZoneH * 0.1;
			style = 0+2;
			text = "Arsenal";
			borderSize = 0;
			colorBackground[] = {1,1,1,0};
			colorBackgroundActive[] = {0.502,0.502,0.502,1};
			colorBackgroundDisabled[] = {0.2,0.2,0.2,1};
			colorBorder[] = {0,0,0,1};
			colorDisabled[] = {0.2,0.2,0.2,1};
			colorFocused[] = {0.2,0.2,0.2,1};
			colorShadow[] = {0,0,0,0};
			colorText[] = {0,0,0,1};
			font = "Caveat";
			offsetPressedX = 0.0001;
			offsetPressedY = 0.0001;
			offsetX = 0;
			offsetY = 0;
			sizeEx = "0.03 / (getResolution select 5)";
			soundClick[] = {"\A3\ui_f\data\sound\RscButton\soundClick",0.09,1.0};
			soundEnter[] = {"\A3\ui_f\data\sound\RscButton\soundEnter",0.09,1.0};
			soundEscape[] = {"\A3\ui_f\data\sound\RscButton\soundEscape",0.09,1.0};
			soundPush[] = {"\A3\ui_f\data\sound\RscButton\soundPush",0.09,1.0};
			action = "closeDialog 0; call UAMTlo_fnc_loadoutArsenal;"
		};

		class BtnLoadouts: BtnArsenal
		{
			idc = 102;
			y = safeZoneY + safeZoneH * 0.45;
			text = "Loadouts";
			default = false;
			onButtonClick = "";
			action = "closeDialog 0; call UAMTlod_fnc_loadoutDialogCreateDialog";
		};

		class BtnTeleports: BtnArsenal
		{
			idc = 103;
			y = safeZoneY + safeZoneH * 0.6;
			text = "Teleport";
			default = false;
			onButtonClick = "";
			action = "closeDialog 0; call UAMTtpd_fnc_teleportDialogCreateDialog";
		};

		class BtnClose: BtnArsenal
		{
			idc = 300;
			x = safeZoneX + safeZoneW * 0.608;
			y = safeZoneY + safeZoneH * 0.225;
			w = safeZoneW * 0.022;
			h = safeZoneH * 0.02;
			text = "Close";
			sizeEx = "0.02 / (getResolution select 5)";
			action = "closeDialog 0;";
		};
	};
};
