class textInputDialog
{
	idd = 5963; // Unique ID
	name = "TextInputDialog";
	movingEnable = false;

	class controls {
		class Background : RscText {
			idc = 1111; // Control ID for scripting
			type = 0;
			x = safeZoneX + (safeZoneW * 0.365);
			y = safeZoneY + (safeZoneW * 0.27);
			w = safeZoneW * 0.27;
			h = safeZoneH * 0.16;
			colorBackground[] = {0.102,0.102,0.102,0.6706};
		};

		class TitleFrame : RscFrame {
			idc = 1110; // Control ID for scripting
			style = 64;
			text = "Text Input";
			x = safeZoneX + (safeZoneW * 0.3675);
			y = safeZoneY + (safeZoneW * 0.2705);
			w = safeZoneW * 0.265;
			h = safeZoneH * 0.15;
			sizeEx = "0.015 / (getResolution select 5)";
			colorText[] = {0.98,0.63,0.1,1};
		};

		class TextPlaceholder : RscText {
			idc = 1100; // Control ID for scripting
			text = "Placeholder Text being replaced";
			x = safeZoneX + (safeZoneW * 0.375);
			y = safeZoneY + (safeZoneW * 0.288);
			w = safeZoneW * 0.26;
			h = safeZoneH * 0.02;
			colorBackground[] = {0,0,0,0};
			colorText[] = {0.8,0.8,0.8,1};
			sizeEx = "0.018 / (getResolution select 5)";
		};

		class TextInputBox : RscEdit {
			idc = 1000; // Control ID for scripting
			x = safeZoneX + (safeZoneW * 0.375);
			y = safeZoneY + (safeZoneW * 0.31);
			w = safeZoneW * 0.25;
			h = safeZoneH * 0.03;
			colorBackground[] = {0,0,0,1};
		};

		class SubmitButton : RscButton {
			idc = 1600;
			text = "Submit";
			x = safeZoneX + (safeZoneW * 0.45);
			y = safeZoneY + (safeZoneW * 0.345);
			w = safeZoneW * 0.1;
			h = safeZoneH * 0.035;
			style = 2;
			borderSize = 0;
			colorBackground[] = {0.302,0.302,0.302,1};
			colorBackgroundActive[] = {0.6,0.6,0.6,1};
			colorBackgroundDisabled[] = {0.2,0.2,0.2,1};
			colorBorder[] = {0.5843,0.8902,0.349,1};
			colorDisabled[] = {0.2,0.2,0.2,1};
			colorFocused[] = {0.2,0.2,0.2,1};
			colorShadow[] = {0.1,0.1,0.1,1};
			colorText[] = {0.8,0.8,0.8,1};
			font = "PuristaMedium";
			offsetPressedX = 0.005;
			offsetPressedY = 0.005;
			offsetX = 0.001;
			offsetY = 0.001;
			soundClick[] = {"\A3\ui_f\data\sound\RscButton\soundClick",0.09,1.0};
			soundEnter[] = {"\A3\ui_f\data\sound\RscButton\soundEnter",0.09,1.0};
			soundEscape[] = {"\A3\ui_f\data\sound\RscButton\soundEscape",0.09,1.0};
			soundPush[] = {"\A3\ui_f\data\sound\RscButton\soundPush",0.09,1.0};
			shadow = 0;
			sizeEx = "0.02 / (getResolution select 5)";
			// Action retrieves text using ctrlText [idc]
			action = "_inputValue = ctrlText 1000; uiNamespace setVariable ['UAMT_displayInputText_input',_inputValue];";
		};
	};
};
