class supportMenuDialogTablet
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
			text = "Support Menu";
			colorBackground[] = {0,0,0,0};
			colorText[] = {0.5843,0.8902,0.349,1};
			font = "PuristaMedium";
			sizeEx = "0.05 / (getResolution select 5)";
		};

		class TitleLineLog
		{
			type = 0;
			idc = 0;
			x = safeZoneX + safeZoneW * 0.4;
			y = safeZoneY + safeZoneH * 0.25;
			w = safeZoneW * 0.2;
			h = safeZoneH * 0.1;
			style = 2;
			text = "Logistics";
			colorBackground[] = {0,0,0,0};
			colorText[] = {0.5843,0.8902,0.349,1};
			font = "PuristaMedium";
			sizeEx = "0.03 / (getResolution select 5)";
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
			h = safeZoneH * 0.5;
		};

		class LogLine: TitleLine
		{
			y = safeZoneY + safeZoneH * 0.24;
			h = safeZoneH * 0.05;
			text = "Logistics";
			sizeEx = "0.03 / (getResolution select 5)";
		};

		class FrameButton1: RscFrame
		{
			type = 0;
			idc = 0;
			style = 160;
			text = "";
			x = safeZoneX + safeZoneW * 0.28;
			y = safeZoneY + safeZoneH * 0.29;
			w = safeZoneW * 0.2;
			h = safeZoneH * 0.06;
			colorBackground[] = {0.5843,0.8902,0.349,1};
			colorText[] = {0.5843,0.8902,0.349,1};
			font = "PuristaMedium";
			sizeEx = "0.02 / (getResolution select 5)";
			class Attributes {
				align = "center"; // Ensures horizontal centering
				valign = "bottom"; // Aligns text to the bottom of the control
				font = "RobotoCondensed";
				color = "#ffffff";
				size = "0.04";
			};
		};

		class Frame1Text: FrameButton1
		{
			idc = 201;
			style = 2;
			text = "99 Remaining - Status: Ready";
			y = safeZoneY + safeZoneH * 0.328;
			h = safeZoneH * 0.02;
			colorBackground[] = {0,0,0,0};
			colorText[] = {0.5843,0.8902,0.349,0.3};
			colorShadow[] = { 0, 0, 0, 0 };
			shadow = 0;
			font = "RobotoCondensedLight";
			sizeEx = "0.014 / (getResolution select 5)";
		};

		// class FrameButton2: FrameButton1
		// {
		// 	y = safeZoneY + safeZoneH * 0.37;
		// };
  //
		// class Frame2Text: Frame1Text
		// {
		// 	idc = 202;
		// 	text = "99 Remaining - Status: Ready";
		// 	y = safeZoneY + safeZoneH * 0.408;
		// };

		class FrameButton3: FrameButton1
		{
			x = safeZoneX + safeZoneW * 0.52;
		};


		class Frame3Text: Frame1Text
		{
			idc = 203;
			text = "99 Remaining - Status: Ready";
			x = safeZoneX + safeZoneW * 0.52;
		};

		// class FrameButton4: FrameButton2
		// {
		// 	x = safeZoneX + safeZoneW * 0.52;
		// };
  //
		// class Frame4Text: Frame2Text
		// {
		// 	idc = 204;
		// 	text = "99 Remaining - Status: Ready";
		// 	x = safeZoneX + safeZoneW * 0.52;
		// };

		class FireLineSep: Headline
		{
			y = safeZoneY + safeZoneH * 0.454;
			x = safeZoneX + safeZoneW * 0.27;
			w = safeZoneW * 0.46;
		};

		class FireLine: LogLine
		{
			y = safeZoneY + safeZoneH * 0.454;
			text = "Fire Support";
		};

		class FrameButton5: FrameButton1
		{
			y = safeZoneY + safeZoneH * 0.51;
		};

		class Frame5Text: Frame1Text
		{
			idc = 205;
			text = "99 Remaining - Status: Ready";
			y = safeZoneY + safeZoneH * 0.548;
		};

		class FrameButton6: FrameButton1
		{
			y = safeZoneY + safeZoneH * 0.59;
		};

		class Frame6Text: Frame1Text
		{
			idc = 206;
			text = "99 Remaining - Status: Ready";
			y = safeZoneY + safeZoneH * 0.628;
		};

		// class FrameButton7: FrameButton1
		// {
		// 	y = safeZoneY + safeZoneH * 0.67;
		// };
  //
		// class Frame7Text: Frame1Text
		// {
		// 	idc = 207;
		// 	text = "99 Remaining - Status: Ready";
		// 	y = safeZoneY + safeZoneH * 0.708;
		// };

		class FrameButton8: FrameButton5
		{
			x = safeZoneX + safeZoneW * 0.52;
		};

		class Frame8Text: Frame5Text
		{
			idc = 208;
			text = "99 Remaining - Status: Ready";
			x = safeZoneX + safeZoneW * 0.52;
		};

		class FrameButton9: FrameButton6
		{
			x = safeZoneX + safeZoneW * 0.52;
		};

		class Frame9Text: Frame6Text
		{
			idc = 209;
			text = "99 Remaining - Status: Ready";
			x = safeZoneX + safeZoneW * 0.52;
		};

		// class FrameButton10: FrameButton7
		// {
		// 	x = safeZoneX + safeZoneW * 0.52;
		// };
  //
		// class Frame10Text: Frame7Text
		// {
		// 	idc = 210;
		// 	text = "99 Remaining - Status: Ready";
		// 	x = safeZoneX + safeZoneW * 0.52;
		// };

	};

	class Controls
	{
		class Btn1
		{
			type = 1;
			idc = 101;
			x = safeZoneX + safeZoneW * 0.282;
			y = safeZoneY + safeZoneH * 0.292;
			w = safeZoneW * 0.196;
			h = safeZoneH * 0.036;
			style = 2;
			text = "Supply Drop";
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
			action = "closeDialog 0; [] spawn sdpDialog_fnc_sdpCreateDialog"
		};

		// class Btn2: Btn1
		// {
		// 	idc = 102;
		// 	y = safeZoneY + safeZoneH * 0.372;
		// 	text = "Button 2";
		// 	default = false;
		// 	onButtonClick = "";
		// 	action = "";
		// };

		class Btn3: Btn1
		{
			idc = 103;
			x = safeZoneX + safeZoneW * 0.522;
			text = "Helicopter Transport";
			default = false;
			onButtonClick = "";
			action = "closeDialog 0; [] call chtDialog_fnc_chtCreateDialog;";
		};

		// class Btn4: Btn2
		// {
		// 	idc = 104;
		// 	x = safeZoneX + safeZoneW * 0.522;
		// 	text = "Button 4";
		// 	default = false;
		// 	onButtonClick = "";
		// 	action = "";
		// };

		class Btn5: Btn1
		{
			idc = 105;
			y = safeZoneY + safeZoneH * 0.512;
			text = "Artillery";
			default = false;
			onButtonClick = "";
			action = "closeDialog 0; [] call artDialog_fnc_artCreateDialog;";
		};

		class Btn6: Btn1
		{
			idc = 106;
			y = safeZoneY + safeZoneH * 0.592;
			text = "CAS (Fixed Wing)";
			default = false;
			onButtonClick = "";
			action = "closeDialog 0; [] call casDialog_fnc_casCreateDialog;";
		};

		// class Btn7: Btn1
		// {
		// 	idc = 107;
		// 	y = safeZoneY + safeZoneH * 0.672;
		// 	text = "Button 7";
		// 	default = false;
		// 	onButtonClick = "";
		// 	action = "";
		// };

		class Btn8: Btn5
		{
			idc = 108;
			x = safeZoneX + safeZoneW * 0.522;
			text = "VLS";
			default = false;
			onButtonClick = "";
			action = "closeDialog 0; [] spawn vlsDialog_fnc_vlsCreateDialog;";
		};

		class Btn9: Btn6
		{
			idc = 109;
			x = safeZoneX + safeZoneW * 0.522;
			text = "CAS (Rotary Wing)";
			default = false;
			onButtonClick = "";
			action = "closeDialog 0; [] spawn hfsDialog_fnc_hfsCreateDialog;";
		};

		// class Btn10: Btn7
		// {
		// 	idc = 110;
		// 	x = safeZoneX + safeZoneW * 0.522;
		// 	text = "Button 10";
		// 	default = false;
		// 	onButtonClick = "";
		// 	action = "";
		// };

		class BtnClose: Btn1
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
