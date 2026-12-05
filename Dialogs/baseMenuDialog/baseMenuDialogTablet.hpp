class baseMenuDialogTablet
{
	idd = 98001;

	class ControlsBackground
	{
		class Background
		{
			type = 0;
			idc = 0;
			x = safeZoneX + safeZoneW * -0.00625;
			y = safeZoneY + safeZoneH * 0;
			w = safeZoneW * 1.0125;
			h = safeZoneH * 1;
			style = 48;
			text = "Dialogs\MilitaryInterfaceTablet.paa";
			colorBackground[] = {0,0,0,0};
			colorText[] = {1,1,1,1};
			font = "PuristaMedium";
			sizeEx = "0.02 / (getResolution select 5)";
		};

		class TitleLine
		{
			type = 0;
			idc = 0;
			x = safeZoneX + safeZoneW * 0.4;
			y = safeZoneY + safeZoneH * 0.11;
			w = safeZoneW * 0.2;
			h = safeZoneH * 0.2;
			style = 2;
			text = "Base Menu";
			colorBackground[] = {0,0,0,0};
			colorText[] = {0.5843,0.8902,0.349,1};
			font = "PuristaMedium";
			sizeEx = "0.05 / (getResolution select 5)";
		};

		class Headline
		{
			type = 0;
			idc = 0;
			x = safeZoneX + safeZoneW * 0.23;
			y = safeZoneY + safeZoneH * 0.17870371;
			w = safeZoneW * 0.537;
			h = safeZoneH * 0.002;
			style = 0;
			text = "";
			colorBackground[] = {0.5843,0.8902,0.349,1};
			colorText[] = {0,0,0,1};
			font = "PuristaMedium";
			sizeEx = "0.02 / (getResolution select 5)";
		};

		class BottomLine: Headline
		{
			y = safeZoneY + safeZoneH * 0.79;
		};

		class MapFrame: Headline
		{
			colorBackground[] = {0,0,0,1};
			y = safeZoneY + safeZoneH * 0.25;
			h = safeZoneH * 0.47;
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
			colorBackground[] = {0.5843,0.8902,0.349,1};
			colorText[] = {0.5843,0.8902,0.349,1};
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
			colorBackground[] = {0,0,0,0.2};
			colorBackgroundActive[] = {0.5843,0.8902,0.349,0.5};
			colorBackgroundDisabled[] = {0.102,0.102,0.102,1};
			colorBorder[] = {0.5843,0.8902,0.349,1};
			colorDisabled[] = {0.2,0.2,0.2,1};
			colorFocused[] = {0,0,0,0.2};
			colorShadow[] = {0,0,0,1};
			colorText[] = {0.5843,0.8902,0.349,1};
			font = "PuristaMedium";
			offsetPressedX = 0.0001;
			offsetPressedY = 0.0001;
			offsetX = 0;
			offsetY = 0;
			sizeEx = "0.02 / (getResolution select 5)";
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
			x = safeZoneX + safeZoneW * 0.74;
			y = safeZoneY + safeZoneH * 0.153;
			w = safeZoneW * 0.027;
			h = safeZoneH * 0.017;
			colorBackground[] = {0.302,0.302,0.302,1};
			colorBackgroundActive[] = {0.6,0.6,0.6,1};
			colorBackgroundDisabled[] = {0.102,0.102,0.102,1};
			colorBorder[] = {0.5843,0.8902,0.349,1};
			colorDisabled[] = {0.2,0.2,0.2,1};
			colorFocused[] = {0.2,0.2,0.2,1};
			colorShadow[] = {0,0,0,1};
			colorText[] = {0.5843,0.8902,0.349,1};
			text = "Close";
			sizeEx = "0.015 / (getResolution select 5)";
			action = "closeDialog 0;";
		};
	};
};
