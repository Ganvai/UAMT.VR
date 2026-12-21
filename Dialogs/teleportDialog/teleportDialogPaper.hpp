class teleportDialogPaper
{
	idd = 98003;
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
			text = "Teleport";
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
			x = safeZoneX + safeZoneW * 0.4;
			y = safeZoneY + safeZoneH * 0.67;
			w = safeZoneW * 0.2;
			h = safeZoneH * 0.08;
			colorBackground[] = {0,0,0,1};
			colorText[] = {0,0,0,1};
			font = "PuristaMedium";
			sizeEx = "0.02 / (getResolution select 5)";
		};

		class FrameList: FrameButton1
		{
			type = 0;
			idc = 0;
			style = 160;
			text = "";
			x = safeZoneX + safeZoneW * 0.38;
			y = safeZoneY + safeZoneH * 0.27;
			w = safeZoneW * 0.24;
			h = safeZoneH * 0.38;
			font = "PuristaMedium";
			sizeEx = "0.02 / (getResolution select 5)";
		};

	};

	class Controls
	{
		class BtnDudd
		{
			type = 1;
			idc = 999666;
			x = safeZoneX + safeZoneW * 0.000001;
			y = safeZoneY + safeZoneH * 0.000001;
			w = safeZoneW * 0.00000001;
			h = safeZoneH * 0.00000001;
			style = 0+2;
			text = "";
			borderSize = 0;
			colorBackground[] = {0,0,0,0};
			colorBackgroundActive[] = {0,0,0,0};
			colorBackgroundDisabled[] = {0,0,0,0};
			colorBorder[] = {0,0,0,0};
			colorDisabled[] = {0,0,0,0};
			colorFocused[] = {0,0,0,0};
			colorShadow[] = {0,0,0,0};
			colorText[] = {0,0,0,0};
			font = "PuristaMedium";
			offsetPressedX = 0.001;
			offsetPressedY = 0.001;
			offsetX = 0;
			offsetY = 0;
			sizeEx = (((((safezoneW / safezoneH) min 0.001) / 0.001) / 25) * 1);
			soundClick[] = {"\A3\ui_f\data\sound\RscButton\soundClick",0.09,1.0};
			soundEnter[] = {"\A3\ui_f\data\sound\RscButton\soundEnter",0.09,1.0};
			soundEscape[] = {"\A3\ui_f\data\sound\RscButton\soundEscape",0.09,1.0};
			soundPush[] = {"\A3\ui_f\data\sound\RscButton\soundPush",0.09,1.0};
			shadow = 0;
			default = true;
		};

		class BtnArsenal
		{
			type = 1;
			idc = 101;
			x = safeZoneX + safeZoneW * 0.4025;
			y = safeZoneY + safeZoneH * 0.675;
			w = safeZoneW * 0.195;
			h = safeZoneH * 0.07;
			style = 0+2;
			text = "Teleport to Group";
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
			period = 0;
			sizeEx = "0.03 / (getResolution select 5)";
			soundClick[] = {"\A3\ui_f\data\sound\RscButton\soundClick",0.09,1.0};
			soundEnter[] = {"\A3\ui_f\data\sound\RscButton\soundEnter",0.09,1.0};
			soundEscape[] = {"\A3\ui_f\data\sound\RscButton\soundEscape",0.09,1.0};
			soundPush[] = {"\A3\ui_f\data\sound\RscButton\soundPush",0.09,1.0};
			action = "call UAMTtpd_fnc_teleport;";
		};

		class List
		{
			type = 5;
			idc = 100;
			x = safeZoneX + safeZoneW * 0.382;
			y = safeZoneY + safeZoneH * 0.2725;
			w = safeZoneW * 0.236;
			h = safeZoneH * 0.375;
			style = 16;
			borderSize = 0.001;
			colorBackground[] = {0,0,0,0};
			colorSelectBackground[] = {0.988,0.933,0.698,1};
			colorSelectBackground2[] = {0.988,0.933,0.698,1};
			colorBorder[] = {0.5843,0.8902,0.349,1};
			colorDisabled[] = {0.2,0.2,0.2,1};
			colorSelect[] = {0,0,0,1};
			colorText[] = {0,0,0,1};
			colorPicture[] = {1,1,1,1};
			font = "Caveat";
			maxHistoryDelay = 0;
			rowHeight = 0;
			sizeEx = "0.02 / (getResolution select 5)";
			soundSelect[] = {"\A3\ui_f\data\sound\RscListbox\soundSelect",0.09,1.0};
			class ListScrollBar
			{
				color[] = {1,1,1,1};
				thumb = "\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
				arrowFull = "\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
				arrowEmpty = "\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
				border = "\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";

			};
			onLoad = "[_this select 0] call UAMTtpd_fnc_getPlayerGroups;";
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
