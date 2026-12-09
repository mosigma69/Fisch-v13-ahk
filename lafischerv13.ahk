#SingleInstance Force
global ApprStop := false, ApprRunning := false
setkeydelay, -1
setmousedelay, -1
setbatchlines, -1
SetTitleMatchMode 2

CoordMode, Tooltip, Relative
CoordMode, Pixel, Relative
CoordMode, Mouse, Relative

;		GUI		==============================================================================================================;

MacroActive := false
SilentLoad := false
CodeKeys := "Control|FishBarColorTolerance|WhiteBarColorTolerance|ArrowColorTolerance|FishColor|BarColor|BarRightColor|ArrowColor|FishOffset|BarPad|FishLostFrames"
LostCount := 0
AutoNuke := true
SwList := "FishColor|BarColor|BarRightColor|ArrowColor|ApprColor|GoldColor"
KeyList := "AutoLowerGraphics|AutoZoomInCamera|AutoLookDownCamera|RestartDelay|HoldRodCastDuration|WaitForBobberDelay|BaitDelay|Sera|ShakeMode|ShakeFailsafe|ClickShakeColorTolerance|ClickScanDelay|Control|FishBarColorTolerance|WhiteBarColorTolerance|ArrowColorTolerance|ScanDelay|SideBarRatio|SideDelay|StableRightMultiplier|StableRightDivision|StableLeftMultiplier|StableLeftDivision|UnstableRightMultiplier|UnstableRightDivision|UnstableLeftMultiplier|UnstableLeftDivision|RightAnkleBreakMultiplier|LeftAnkleBreakMultiplier|FishColor|BarColor|BarRightColor|ArrowColor|FishOffset|BarPad|FishLostFrames|AutoFeed|AutoNuke|NukeSwap|AutoTotem|TotemKey|RodKey|TotemCatches|TotemPopDelay|ApprTarget|ApprColor|ApprTol|GoldColor|GoldTol|PriceArea|LogArea|ApprDelay|ApprMax|ApprTotem|ApprTotemTries|ApprItemKey"

; V13: dark theme. Settings live on 3 "pages" that the sidebar shows/hides.
; (No Tab control, because AutoHotkey v1 Tab controls can't be themed dark.)
ACCENT := "A78BFA"
OUTLINE := "3B2F63"
FontName := "Bahnschrift"

Gui, +AlwaysOnTop +HwndMainHwnd -Caption
OnMessage(0x201, "DragWindow")
Gui, Color, 0D0B14, 1B1727
Gui, Margin, 0, 0
Gui, Font, s9 cECE9F5, %FontName%

; --- Rail: the slim menu that is always visible on the left ---------------------------
; Hover over it and the full menu (the "flyout" card, built further down) pops up over it.
Gui, Add, Text, x72 y0 w1 h560 Background2A2340
Gui, Font, s11 Bold c%ACCENT%, %FontName%
Gui, Add, Text, x4 y26 w64 h44 +0x200 Center, FV13
Gui, Add, Text, x8 y118 w56 h38 Background2A2340 vRailPill
RoundCtrl("RailPill", 56, 38, 38)
Gui, Font, s12 Norm cA39FB5, %FontName%
Gui, Add, Text, x8 y118 w56 h38 +0x200 Center BackgroundTrans vRail1 gNav1, G
Gui, Add, Text, x8 y162 w56 h38 +0x200 Center BackgroundTrans vRail2 gNav2, S
Gui, Add, Text, x8 y206 w56 h38 +0x200 Center BackgroundTrans vRail3 gNav3, M
Gui, Add, Text, x8 y250 w56 h38 +0x200 Center BackgroundTrans vRail4 gNav4, A
Gui, Add, Text, x8 y294 w56 h38 +0x200 Center BackgroundTrans vRail5 gNav5, U
Gui, Add, Text, x8 y338 w56 h38 +0x200 Center BackgroundTrans vRail6 gNav6, T
Gui, Font, s7 Bold c6F6A85, %FontName%
Gui, Add, Text, x8 y522 w56 Center, HOVER
Gui, Font, s9 Norm cECE9F5, %FontName%

Gui, Font, s11 Bold c6F6A85, %FontName%
Gui, Add, Text, x676 y14 w28 h26 +0x200 Center gMinGui, -
Gui, Add, Text, x708 y14 w28 h26 +0x200 Center gGuiClose, x
Gui, Font, s9 Norm cECE9F5, %FontName%

; Hidden tab control: it only exists so AutoHotkey shows/hides each page's controls.
; It sits outside the visible window; the sidebar switches it with GuiControl, Choose.
Gui, Add, Tab2, x-20 y-20 w6 h6 vPageTab, General|Shake|Minigame|Advanced|Utilities|Tools

; --- Page 1: General -------------------------------------------------------------------
Gui, Tab, 1
AddTitle(1, "General Settings")
AddCheck(1, 100, 80, "Auto Lower Graphics", "AutoLowerGraphics")
AddCheck(1, 100, 112, "Auto Zoom In", "AutoZoomInCamera")
AddCheck(1, 100, 144, "Enable Camera (outdated)", "AutoEnableCameraMode", "Disabled Checked0")
AddCheck(1, 100, 176, "Auto Look Down", "AutoLookDownCamera")
AddCheck(1, 100, 208, "Auto Blur (outdated)", "AutoBlurCamera", "Disabled")
AddCheck(1, 100, 240, "Seraphic Rod Check", "Sera")
AddHint(1, 122, 262, "Only enable this if you are using the Seraphic Rod.")
AddCheck(1, 100, 278, "Auto Feed (Hammy Shork rod)", "AutoFeed")
AddHeader(1, 100, 300, "TIMING")
AddField(1, 100, 328, "Restart Delay (ms):", "RestartDelay", 1500)
AddField(1, 100, 364, "Hold Rod Cast Duration (ms):", "HoldRodCastDuration", 600)
AddField(1, 100, 400, "Wait for Bobber to Land (ms):", "WaitForBobberDelay", 1000)
AddField(1, 100, 436, "Bait Delay (ms):", "BaitDelay", 300)
AddHint(1, 100, 474, "Bait Delay default is 300.")

AddHeader(1, 460, 80, "TIPS")
AddHint(1, 460, 108, "- First time? Check all the boxes.`n- If it does not start, click the camera icon (top right).`n- Restart Delay: wait before the macro restarts.`n- Hold Rod Cast Duration: raise it if you have high ping.`n- Cannot load or save settings? Right-click the macro and choose Run as Admin.", 250)
AddHeader(1, 460, 300, "LINKS")
AddLink(1, 460, 328, "Join White Sands Macros", "LinkDiscord")
AddLink(1, 460, 356, "Pre-setup guide (Discord only)", "LinkSetup")
AddHeader(1, 460, 396, "EXTRAS")
AddHint(1, 460, 420, "Auto Nuke is always on: it balances the nuke with Q and E.", 250)
AddCheck(1, 460, 452, "Swap Q and E (only if it tilts the wrong way)", "NukeSwap")

; --- Page 2: Shake ---------------------------------------------------------------------
Gui, Tab, 2
AddTitle(2, "Shake Settings")
AddCombo(2, 100, 80, "Shake Mode:", "ShakeMode", "Click", 120)
AddField(2, 100, 116, "Shake Failsafe (sec):", "ShakeFailsafe", 20)
AddField(2, 100, 152, "Click Shake Color Tolerance:", "ClickShakeColorTolerance", 3)
AddField(2, 100, 188, "Click Scan Delay (ms):", "ClickScanDelay", 10)
AddHeader(2, 460, 80, "NOTES")
AddHint(2, 460, 108, "- Shake Failsafe: seconds before restarting if the shake fails.`n- Click Scan Delay: adjusts the click speed.`n`n- Already set up? Load settings -> Save settings -> Start Macro.", 250)

; --- Page 3: Minigame (colors live here) ----------------------------------------------
Gui, Tab, 3
AddTitle(3, "Minigame Settings")
AddWarn(3, 100, 58, "Check the Control stat of your rod!")
AddField(3, 100, 88, "Control Value:", "Control", 0, 80, 130)
AddHeader(3, 100, 124, "COLORS")
AddHint(3, 254, 122, "Color (hex)", 80)
AddHint(3, 338, 122, "Tol.", 40)
AddColorRow(3, 148, "Fish line", "FishColor", "434B5B", "FishBarColorTolerance", 5, "PickFish", "DefFish")
AddColorRow(3, 182, "Bar left", "BarColor", "FFFFFF", "WhiteBarColorTolerance", 15, "PickBarL", "DefBarL")
AddColorRow(3, 216, "Bar right", "BarRightColor", "", "", "", "PickBarR", "DefBarR")
AddColorRow(3, 250, "Arrow / star", "ArrowColor", "848587", "ArrowColorTolerance", 6, "PickArrow", "DefArrow")
AddHeader(3, 100, 292, "DETECTION")
AddField(3, 100, 316, "Fish Center Offset (px):", "FishOffset", 0, 80, 200)
AddField(3, 100, 350, "Search Area Padding (px):", "BarPad", 0, 80, 200)
AddField(3, 100, 384, "Fish Lost Frames:", "FishLostFrames", 1, 80, 200)
AddField(3, 100, 418, "Scan Delay:", "ScanDelay", 10, 80, 200)
AddLink(3, 100, 458, "Minigame Settings Guide", "LinkGuide")
AddHeader(3, 460, 80, "WHAT THESE DO")
AddHint(3, 460, 108, "- Fish line: the fish marker's outline color.`n- Bar left / right: the player bar's edges. Right is optional and gives the exact center.`n- Arrow / star: marker at the bar's center (backup).`n- Tol.: how close a color must be. The bar's left and right share one.`n- Pick: drag a box tightly around that part in-game and its color is filled in.`n- Offset, Padding, Lost Frames: fine tuning.`n- In Roblox, press K to show the search area.", 250)
AddHeader(3, 460, 340, "SHARE YOUR MINIGAME SETTINGS")
AddLink(3, 460, 366, "Copy minigame code", "CopyCode")
AddLink(3, 460, 392, "Paste minigame code", "PasteCode")

; --- Page 4: Advanced ---------------------------------------------------------------------
Gui, Tab, 4
AddTitle(4, "Advanced Minigame Settings")
AddField(4, 100, 92, "Side Bar Ratio:", "SideBarRatio", 0.7, 80, 170)
AddField(4, 100, 128, "Side Bar Delay:", "SideDelay", 400, 80, 170)
AddHint(4, 100, 170, "Most people never need to change these.", 280)
AddField(4, 420, 92, "Stable Right Multiplier:", "StableRightMultiplier", 2.36, 70, 190)
AddField(4, 420, 128, "Stable Right Division:", "StableRightDivision", 1.55, 70, 190)
AddField(4, 420, 164, "Stable Left Multiplier:", "StableLeftMultiplier", 1.211, 70, 190)
AddField(4, 420, 200, "Stable Left Division:", "StableLeftDivision", 1.12, 70, 190)
AddField(4, 420, 236, "Unstable Right Multiplier:", "UnstableRightMultiplier", 2.665, 70, 190)
AddField(4, 420, 272, "Unstable Right Division:", "UnstableRightDivision", 1.5, 70, 190)
AddField(4, 420, 308, "Unstable Left Multiplier:", "UnstableLeftMultiplier", 2.19, 70, 190)
AddField(4, 420, 344, "Unstable Left Division:", "UnstableLeftDivision", 1, 70, 190)
AddField(4, 420, 380, "Right Ankle Break Multiplier:", "RightAnkleBreakMultiplier", 0.75, 70, 190)
AddField(4, 420, 416, "Left Ankle Break Multiplier:", "LeftAnkleBreakMultiplier", 0.45, 70, 190)

; --- Page 5: Utilities ---------------------------------------------------------------------
Gui, Tab, 5
AddTitle(5, "Utilities")
AddHeader(5, 100, 70, "AUTO TOTEM (WHILE FISHING)")
AddCheck(5, 100, 96, "Auto Totem while fishing", "AutoTotem")
AddHint(5, 100, 128, "(Put the totem you want to use in your hotbar, then type that slot number in the box below.)", 360)
AddField(5, 100, 168, "Totem slot number:", "TotemKey", 5, 80, 200)
AddField(5, 100, 204, "Rod slot number:", "RodKey", 1, 80, 200)
AddField(5, 100, 240, "Use every (catches):", "TotemCatches", 30, 80, 200)
AddField(5, 100, 276, "Pop delay (ms):", "TotemPopDelay", 2500, 80, 200)
AddHint(5, 100, 330, "The same totem slot and delay are used by Auto Appraisal. Its own on/off box and try count are on the Tools page (Use totem while appraising).", 360)
AddHeader(5, 500, 80, "NOTES")
AddHint(5, 500, 108, "- Put the totem you want in a hotbar slot and type that slot number.`n- Any totem works: the macro presses the slot, waits, clicks, then holds your rod again.`n- Fishing: counts your catches and uses it between catches.`n- Appraising: counts appraisal tries (see Tools).`n- Pop delay: wait after equipping and after using it.", 210)

; --- Page 6: Tools (Auto Appraisal) -----------------------------------------------------------
Gui, Tab, 6
AddTitle(6, "Tools")
AddHeader(6, 100, 70, "AUTO APPRAISAL")
AddLabel(6, 100, 104, "Stop when it becomes:")
Gui, Add, DropDownList, x254 y100 w190 r14 vApprTarget gApprChosen, Albino|Darkened|Negative|Glossy|Bioluminescent|Lunar|Translucent|Electric|Hexed|Silver|Entrenched|Frozen|Mosaic|Scorched|Amber|Abyssal|Coral|Decayed|Gusty|Poisoned|Fossilized|Vined|Crimson|Honey|Midas|Petrified|Boreal|Fallen|Greedy|Spirit|Mourned|Mythical|Shrouded
AddColorRow(6, 138, "Mutation color", "ApprColor", "", "ApprTol", 25, "PickApprColor", "DefApprColor")
AddColorRow(6, 176, "Price color (gold)", "GoldColor", "E3E798", "GoldTol", 25, "PickGold", "DefGold")
AddField(6, 100, 214, "Price area (x1,y1,x2,y2):", "PriceArea", "", 170, 190)
AddField(6, 100, 250, "Result area (x1,y1,x2,y2):", "LogArea", "", 170, 190)
AddLink(6, 480, 221, "Pick price area", "PickPrice")
AddLink(6, 480, 257, "Pick result area", "PickLog")
AddField(6, 100, 286, "Wait after each appraise (ms):", "ApprDelay", 3000, 80, 230)
AddField(6, 100, 322, "Max tries:", "ApprMax", 300, 80, 230)
AddCheck(6, 500, 286, "Use totem while appraising", "ApprTotem")
AddField(6, 500, 322, "Every (tries):", "ApprTotemTries", 30, 60, 110)
AddField(6, 500, 358, "Key to hold after:", "ApprItemKey", "", 60, 110)
AddLink(6, 100, 372, "Start appraising", "StartAppraise")
AddLink(6, 250, 372, "Show scan areas", "ShowApprAreas")
AddLink(6, 380, 372, "Test color match", "TestAppr")
AddHint(6, 100, 398, "Press O or End to stop it (hold it for a moment). Set up once: 1) Stand at the appraiser until the 'Can you appraise it again? [price]' options show. 2) Click Pick price area and drag a box around the whole option 1 line (Pick next to Price color grabs the gold color). 3) Click Pick result area and drag a box over the log where 'Became ...' shows. Show scan areas draws both boxes on screen. Leave an area empty to scan a wide default area. 4) Choose your mutation. Its color is filled in; if it never matches, appraise by hand until you see it once and use Pick next to Mutation color on it.", 500)

; --- Bottom bar: rod preset + config picker + Save / Load / Start / Exit (always visible) ---
Gui, Tab
Gui, Add, Text, x90 y494 w626 h1 Background2A2340
Gui, Font, s7 Bold c6F6A85, %FontName%
Gui, Add, Text, x94 y496, ROD PRESET
Gui, Add, Text, x222 y496, CONFIG
Gui, Font, s9 Norm cECE9F5, %FontName%
Gui, Add, DropDownList, x92 y507 w122 r6 vRodPreset gRodChosen, Astrea Serenade|Hammy Shork|Standard (white bar)
Gui, Add, ComboBox, x220 y507 w96 r6 vDropItem gSelectItem
AddButton(322, 504, 62, 30, "Save", "SaveSettings", "1B1727", "ECE9F5", OUTLINE)
AddButton(388, 504, 62, 30, "Load", "LoadSettings", "1B1727", "ECE9F5", OUTLINE)
AddButton(456, 500, 150, 36, "START MACRO", "Launch", "8B5CF6", "FFFFFF", ACCENT)
AddButton(612, 504, 76, 30, "Exit", "ExitScript", "1B1727", "ECE9F5", OUTLINE)
Gui, Font, s7 Norm c6F6A85, %FontName%
Gui, Add, Text, x90 y541 w626 Center, Based on the macro by AsphaltCake  |  Edited by jojohamed
Gui, Font, s9 Norm cECE9F5, %FontName%

; --- Flyout: its own small window (GUI 4). It eases open over the rail when you hover it. ---
Gui, 4:Default
Gui, +Owner1 +AlwaysOnTop -Caption +ToolWindow +E0x08000000 +HwndFlyHwnd
Gui, Color, 0D0B14, 1B1727
Gui, Margin, 0, 0
Gui, Font, s9 cECE9F5, %FontName%
Gui, Add, Text, x0 y0 w190 h380 Background3B2F63 vFlyO
Gui, Add, Text, x1 y1 w188 h378 Background0D0B14 vFlyBG
RoundCtrl("FlyO", 190, 380, 56)
RoundCtrl("FlyBG", 188, 378, 54)
Gui, Font, s20 Bold cFFFFFF, %FontName%
Gui, Add, Text, x22 y18 w150 h36, FISCH
Gui, Font, s8 Bold c%ACCENT%, %FontName%
Gui, Add, Text, x24 y58 w150, MACRO  V13
Gui, Add, Text, x8 y110 w172 h38 Background2A2340 vNavPill
RoundCtrl("NavPill", 172, 38, 38)
Gui, Font, s10 Norm cA39FB5, %FontName%
Gui, Add, Text, x26 y110 w150 h38 +0x200 BackgroundTrans vNav1 gNav1, General
Gui, Add, Text, x26 y154 w150 h38 +0x200 BackgroundTrans vNav2 gNav2, Shake
Gui, Add, Text, x26 y198 w150 h38 +0x200 BackgroundTrans vNav3 gNav3, Minigame
Gui, Add, Text, x26 y242 w150 h38 +0x200 BackgroundTrans vNav4 gNav4, Advanced
Gui, Add, Text, x26 y286 w150 h38 +0x200 BackgroundTrans vNav5 gNav5, Utilities
Gui, Add, Text, x26 y330 w150 h38 +0x200 BackgroundTrans vNav6 gNav6, Tools
Gui, 1:Default

FlyTarget := false
FlyShown := false
FlyPos := 0
ShowPage(1)
Gui, Show, w740 h560, Fisch Macro V13
WinSet, Region, 0-0 W740 H560 R40-40, ahk_id %MainHwnd%
SetTimer, HoverCheck, 40
SetTimer, SwatchTick, 250

; Built-in configs: created once if missing, then they show up in the dropdown like any other.
; (Never overwritten, so your own tweaks to them are kept.)
MakeBuiltin("AstreaSerenade", "0.3|10|8|25|8F7B59|D8C55B|9E59FF|E9D7FE|4|10|5|0")
MakeBuiltin("HammyShork", "0.15|5|8|8|434B5B|464646|464646|464646|0|10|3|1")

Loop, %A_ScriptDir%\*.ini
{
    StringTrimRight, fileName, A_LoopFileName, 4
    if (fileName = "private")
        continue
    GuiControl,, DropItem, %fileName%
}

SettingsFileName := A_ScriptDir . "\default.ini"

SilentLoad := true
Gosub, LoadSettings
SilentLoad := false

SelectItem:
	Gui, 1:Submit, NoHide
	if (DropItem = "")
		SettingsFileName := A_ScriptDir . "\default.ini"
	else
		SettingsFileName := A_ScriptDir . "\" . DropItem . ".ini"
Return

; V13: color picker - drag a box around a part of the minigame and its main color is filled in
PickFish:
	PickTarget := "FishColor"
	PickName := "fish"
	gosub, DoPick
return
PickBarL:
	PickTarget := "BarColor"
	PickName := "bar's left edge"
	gosub, DoPick
return
PickBarR:
	PickTarget := "BarRightColor"
	PickName := "bar's right edge"
	gosub, DoPick
return
PickApprColor:
	PickTarget := "ApprColor"
	PickName := "mutation name in the result log"
	gosub, DoPick
return
PickGold:
	PickTarget := "GoldColor"
	PickName := "appraise option (whole line)"
	gosub, DoPick
return
PickPrice:
	PickTarget := "PriceArea"
	PickName := "appraise option (whole line)"
	gosub, DoPick
return
PickLog:
	PickTarget := "LogArea"
	PickName := "result log"
	gosub, DoPick
return
PickArrow:
	PickTarget := "ArrowColor"
	PickName := "center marker"
	gosub, DoPick
return

DoPick:
	Gui, 1:Hide
	Gui, 4:Hide
	CoordMode, Mouse, Screen
	CoordMode, Pixel, Screen
	_cancel := false
	ApprStop := false
	ApprRunning := true
	Loop, 5
	{
		_n := 6 - A_Index
		ToolTip, Get the minigame on screen. Picking the %PickName% in %_n% (press O or End to cancel)
		if (StopSleep(1000))
		{
			_cancel := true
			break
		}
	}
	if (!_cancel)
	{
		Gui, 7:+AlwaysOnTop -Caption +ToolWindow +HwndPickCover
		Gui, 7:Color, 000000
		Gui, 7:Show, x0 y0 w%A_ScreenWidth% h%A_ScreenHeight% NoActivate
		WinSet, Transparent, 2, ahk_id %PickCover%
		Gui, 6:+AlwaysOnTop -Caption +ToolWindow +E0x20 +HwndPickBox
		Gui, 6:Color, 8B5CF6
		ToolTip, Drag a box tightly around the %PickName% (press O or End to cancel)
		while (!GetKeyState("LButton", "P"))
		{
			if (StopPressed())
			{
				_cancel := true
				break
			}
			Sleep 10
		}
	}
	if (!_cancel)
	{
		MouseGetPos, _x1, _y1
		_x2 := _x1
		_y2 := _y1
		while GetKeyState("LButton", "P")
		{
			if (StopPressed())
			{
				_cancel := true
				break
			}
			MouseGetPos, _x2, _y2
			_rx := (_x1 < _x2) ? _x1 : _x2
			_ry := (_y1 < _y2) ? _y1 : _y2
			_rw := Abs(_x2 - _x1) + 1
			_rh := Abs(_y2 - _y1) + 1
			Gui, 6:Show, x%_rx% y%_ry% w%_rw% h%_rh% NoActivate
			WinSet, Transparent, 90, ahk_id %PickBox%
			Sleep 15
		}
	}
	Gui, 6:Destroy
	Gui, 7:Destroy
	ToolTip
	ApprRunning := false
	if (!_cancel)
	{
		Sleep 80
		_rx := (_x1 < _x2) ? _x1 : _x2
		_ry := (_y1 < _y2) ? _y1 : _y2
		_rw := Abs(_x2 - _x1) + 1
		_rh := Abs(_y2 - _y1) + 1
		_text := (PickTarget = "GoldColor" || PickTarget = "ApprColor")
		_div := _text ? 30 : 12
		_sx := _rw // _div
		_sy := _rh // _div
		if (_sx < 1)
			_sx := 1
		if (_sy < 1)
			_sy := 1
		_cnt := {}
		_best := ""
		_bn := 0
		_yy := _ry
		while (_yy < _ry + _rh)
		{
			_xx := _rx
			while (_xx < _rx + _rw)
			{
				PixelGetColor, _c, %_xx%, %_yy%, RGB
				_h := SubStr(_c, 3)
				_cnt[_h] := (_cnt[_h] ? _cnt[_h] : 0) + 1
				if (_cnt[_h] > _bn)
				{
					_bn := _cnt[_h]
					_best := _h
				}
				_xx += _sx
			}
			_yy += _sy
		}
		; for text (thin letters) pick the color that stands out most from the background, not the most common one
		if (_text && _best != "")
		{
			_br := ("0x" . SubStr(_best, 1, 2)) + 0
			_bg := ("0x" . SubStr(_best, 3, 2)) + 0
			_bb := ("0x" . SubStr(_best, 5, 2)) + 0
			_ts := 0
			for _k, _v in _cnt
			{
				if (_v < 2)
					continue
				_dr := (("0x" . SubStr(_k, 1, 2)) + 0) - _br
				_dg := (("0x" . SubStr(_k, 3, 2)) + 0) - _bg
				_db := (("0x" . SubStr(_k, 5, 2)) + 0) - _bb
				_sc := _v * Sqrt(_dr*_dr + _dg*_dg + _db*_db)
				if (_sc > _ts)
				{
					_ts := _sc
					_best := _k
				}
			}
		}
		if (_best != "")
		{
			Gui, 1:Default
			if (PickTarget != "LogArea" && PickTarget != "PriceArea")
				GuiControl,, %PickTarget%, %_best%
			_av := ""
			if (PickTarget = "GoldColor")
				_av := "PriceArea"
			else if (PickTarget = "LogArea")
				_av := "LogArea"
			else if (PickTarget = "PriceArea")
				_av := "PriceArea"
			if (_av != "")
			{
				_ax2 := _rx + _rw
				_ay2 := _ry + _rh
				GuiControl,, %_av%, %_rx%`,%_ry%`,%_ax2%`,%_ay2%
			}
		}
	}
	Gui, 1:Show
	Gui, 1:Default
return

; V13: share the minigame settings as one line of text
CopyCode:
	Gui, 1:Submit, NoHide
	_code := "FV13"
	Loop, Parse, CodeKeys, |
	{
		_k := A_LoopField
		_code := _code . ";" . _k . "=" . %_k%
	}
	Clipboard := _code
	Gui, -AlwaysOnTop
	MsgBox, 0x40040, Copied, Minigame code copied. Paste it anywhere to share it., 1.5
	Gui, +AlwaysOnTop
return

PasteCode:
	_c := Clipboard
	if (SubStr(_c, 1, 5) != "FV13;")
	{
		Gui, -AlwaysOnTop
		MsgBox, 0x40030, Paste, That is not a minigame code. Copy one that starts with FV13; and try again.
		Gui, +AlwaysOnTop
		return
	}
	Gui, 1:Default
	Loop, Parse, _c, `;
	{
		if (A_Index = 1)
			continue
		_p := InStr(A_LoopField, "=")
		if (_p < 2)
			continue
		_k := SubStr(A_LoopField, 1, _p - 1)
		_v := SubStr(A_LoopField, _p + 1)
		if InStr("|" . CodeKeys . "|", "|" . _k . "|")
			GuiControl,, %_k%, %_v%
	}
	Gui, -AlwaysOnTop
	MsgBox, 0x40040, Pasted, Minigame code applied. Press Save to keep it., 1.5
	Gui, +AlwaysOnTop
return

; V13: keeps the little color squares in sync with the hex boxes
SwatchTick:
	Gui, 1:Default
	Loop, Parse, SwList, |
	{
		_n := A_LoopField
		GuiControlGet, _sv,, %_n%
		_sv := Trim(_sv)
		if (SubStr(_sv, 1, 1) = "#")
			_sv := SubStr(_sv, 2)
		if (SubStr(_sv, 1, 2) = "0x")
			_sv := SubStr(_sv, 3)
		_col := RegExMatch(_sv, "^[0-9A-Fa-f]{6}$") ? _sv : "1B1727"
		if (SwLast%_n% != _col)
		{
			GuiControl, +c%_col%, Sw%_n%
			SwLast%_n% := _col
		}
	}
return

; V13: Auto Appraisal - presses the gold-priced "appraise again" option until the result log shows your mutation
StartAppraise:
	Gui, 1:Submit, NoHide
	_pa := StrSplit(PriceArea, ",")
	_la := StrSplit(LogArea, ",")
	if (Trim(PriceArea) = "")
		_pa := [0, Round(A_ScreenHeight*0.35), Round(A_ScreenWidth*0.65), Round(A_ScreenHeight*0.85)]
	if (Trim(LogArea) = "")
		_la := [Round(A_ScreenWidth*0.55), Round(A_ScreenHeight*0.7), A_ScreenWidth, A_ScreenHeight]
	_tc := RGBtoBGR(ApprColor)
	_trgb := ("0x" . Trim(ApprColor)) + 0
	_gc := RGBtoBGR(GoldColor)
	if (_pa.MaxIndex() != 4 || _la.MaxIndex() != 4 || _tc = "" || _gc = "")
	{
		Gui, -AlwaysOnTop
		MsgBox, 0x40030, Auto Appraisal, Choose a mutation (or set its color) and check the price color first (see the notes on the page).
		Gui, +AlwaysOnTop
		return
	}
	_tt := (ApprTol > 0) ? ApprTol : 25
	_solid := IsDarkHex(Trim(ApprColor))
	if (_solid && _tt < 28)
		_tt := 28
	_gt := (GoldTol > 0) ? GoldTol : 25
	_dl := (ApprDelay > 0) ? ApprDelay : 3000
	_mx := (ApprMax > 0) ? ApprMax : 300
	_ttn := (ApprTotemTries > 0) ? ApprTotemTries : 30
	Gui, 1:Hide
	Gui, 4:Hide
	CoordMode, Mouse, Screen
	CoordMode, Pixel, Screen
	_stop := false
	ApprStop := false
	ApprRunning := true
	Loop, 5
	{
		_n := 6 - A_Index
		ToolTip, Auto Appraisal starts in %_n% - stand at the appraiser (press O or End to stop)
		if (StopSleep(1000))
		{
			_stop := true
			break
		}
	}
	_tries := 0
	_found := false
	_noprice := 0
	_why := ""
	while (!_stop && !_found && _tries < _mx)
	{
		if (StopPressed())
		{
			_stop := true
			break
		}
		gosub, ApprScan
		if (_stop || StopPressed())
		{
			_stop := true
			break
		}
		if (_hit)
		{
			_found := true
			break
		}
		PixelSearch, _gx, _gy, % _pa[1], % _pa[2], % _pa[3], % _pa[4], %_gc%, %_gt%, Fast
		if ErrorLevel
		{
			_noprice++
			ToolTip, Waiting for the appraise option... (%_noprice%)
			if (_noprice > 40)
			{
				_why := "I could not find the gold price text. Check the price area and color."
				break
			}
			if (StopSleep(400))
			{
				_stop := true
				break
			}
			continue
		}
		_noprice := 0
		_cx := _gx + 4
		_cy := _gy + 6
		if (StopPressed())
		{
			_stop := true
			break
		}
		MouseMove, %_cx%, %_cy%
		Sleep 80
		click, %_cx%, %_cy%
		_tries++
		ToolTip, Appraising %ApprTarget%... try %_tries% (press O or End to stop)
		_waited := 0
		while (_waited < _dl)
		{
			if (StopSleep(500))
			{
				_stop := true
				break
			}
			_waited += 500
			gosub, ApprScan
			if (_stop || _hit)
				break
		}
		if (_stop)
			break
		if (_hit)
		{
			_found := true
			break
		}
		; Auto Totem while appraising: every N tries (only when the box on this page is ticked)
		if (ApprTotem && TotemKey != "" && Mod(_tries, _ttn) = 0)
		{
			gosub, PopTotem
			if (ApprStop || StopPressed())
			{
				_stop := true
				break
			}
		}
	}
	ApprRunning := false
	ToolTip
	Gui, 1:Show
	Gui, 1:Default
	Gui, -AlwaysOnTop
	if (_found)
	{
		MsgBox, 0x40040, Auto Appraisal, Found %ApprTarget% after %_tries% tries.
	}
	else if (_why != "")
		MsgBox, 0x40030, Auto Appraisal, %_why%
	else if (_stop)
		MsgBox, 0x40040, Auto Appraisal, Stopped after %_tries% tries.
	else
		MsgBox, 0x40030, Auto Appraisal, Reached the max tries (%_mx%) without seeing %ApprTarget%.
	Gui, +AlwaysOnTop
return

; Looks for the chosen mutation in the result area once. Sets _hit. A hit must still be there 250 ms later.
; Needs: _la (area), _tc (BGR color), _trgb, _tt (tolerance), _solid (true for near-black text)
ApprScan:
	_hit := false
	if (_solid)
	{
		if (FindSolid(_la[1], _la[2], _la[3], _la[4], _tc, _tt, 12, _fx, _fy) >= 12)
		{
			if (StopSleep(250))
			{
				_stop := true
				return
			}
			if (FindSolid(_la[1], _la[2], _la[3], _la[4], _tc, _tt, 12, _fx, _fy) >= 12)
				_hit := true
		}
	}
	else
	{
		PixelSearch, _fx, _fy, % _la[1], % _la[2], % _la[3], % _la[4], %_tc%, %_tt%, Fast
		if (!ErrorLevel && ColorHits(_fx, _fy, _trgb, _tt, 4) >= 3)
		{
			if (StopSleep(250))
			{
				_stop := true
				return
			}
			PixelSearch, _fx, _fy, % _la[1], % _la[2], % _la[3], % _la[4], %_tc%, %_tt%, Fast
			if (!ErrorLevel && ColorHits(_fx, _fy, _trgb, _tt, 4) >= 3)
				_hit := true
		}
	}
return

; V13: one-time check of the mutation color against the result area (appraise nothing, just report)
TestAppr:
	Gui, 1:Submit, NoHide
	_la := StrSplit(LogArea, ",")
	if (Trim(LogArea) = "")
		_la := [Round(A_ScreenWidth*0.55), Round(A_ScreenHeight*0.7), A_ScreenWidth, A_ScreenHeight]
	_tc := RGBtoBGR(ApprColor)
	_trgb := ("0x" . Trim(ApprColor)) + 0
	_tt := (ApprTol > 0) ? ApprTol : 25
	_solid := IsDarkHex(Trim(ApprColor))
	if (_solid && _tt < 28)
		_tt := 28
	if (_tc = "" || _la.MaxIndex() != 4)
	{
		Gui, -AlwaysOnTop
		MsgBox, 0x40030, Test, Choose a mutation first and check the result area.
		Gui, +AlwaysOnTop
		return
	}
	Gui, 1:Hide
	Gui, 4:Hide
	CoordMode, Pixel, Screen
	ApprStop := false
	ApprRunning := true
	ToolTip, Testing in 3 seconds - show the result log on screen (O or End cancels)
	_tcancel := StopSleep(3000)
	ApprRunning := false
	ToolTip
	if (_tcancel)
	{
		Gui, 1:Show
		Gui, 1:Default
		return
	}
	_seen := ""
	_hits := 0
	if (_solid)
	{
		_hits := FindSolid(_la[1], _la[2], _la[3], _la[4], _tc, _tt, 60, _fx, _fy)
		_miss := (_hits >= 12) ? 0 : 1
		if (_hits > 0)
			PixelGetColor, _seen, %_fx%, %_fy%, RGB
	}
	else
	{
		PixelSearch, _fx, _fy, % _la[1], % _la[2], % _la[3], % _la[4], %_tc%, %_tt%, Fast
		_miss := ErrorLevel
		_hits := _miss ? 0 : ColorHits(_fx, _fy, _trgb, _tt, 4)
		if (!_miss)
		{
			PixelGetColor, _seen, %_fx%, %_fy%, RGB
			if (_hits < 3)
				_miss := 1
		}
	}
	if (!_miss)
	{
		DrawFrame(8, _fx - 12, _fy - 12, _fx + 40, _fy + 22)
		SetTimer, HideApprAreas, -5000
	}
	Gui, 1:Show
	Gui, 1:Default
	Gui, -AlwaysOnTop
	if (_miss)
		MsgBox, 0x40040, Test, No match for %ApprTarget% (color %ApprColor%, tolerance %_tt%) in the result area. Auto Appraisal would keep going. This is correct while the log does not show that mutation.
	else
		MsgBox, 0x40040, Test, MATCH for %ApprTarget% at x=%_fx% y=%_fy% (a frame shows where). Color there: %_seen%. Matching pixels / solid dark blocks found: %_hits% (normal text needs 3, dark text needs 12). Auto Appraisal would stop here.
	Gui, +AlwaysOnTop
return

; V13: draws the Auto Appraisal scan areas on screen for a few seconds
ShowApprAreas:
	Gui, 1:Submit, NoHide
	_pa := StrSplit(PriceArea, ",")
	_la := StrSplit(LogArea, ",")
	if (Trim(PriceArea) = "")
		_pa := [0, Round(A_ScreenHeight*0.35), Round(A_ScreenWidth*0.65), Round(A_ScreenHeight*0.85)]
	if (Trim(LogArea) = "")
		_la := [Round(A_ScreenWidth*0.55), Round(A_ScreenHeight*0.7), A_ScreenWidth, A_ScreenHeight]
	if (_pa.MaxIndex() = 4)
		DrawFrame(8, _pa[1], _pa[2], _pa[3], _pa[4])
	if (_la.MaxIndex() = 4)
		DrawFrame(9, _la[1], _la[2], _la[3], _la[4])
	SetTimer, HideApprAreas, -6000
return
HideApprAreas:
	Gui, 8:Destroy
	Gui, 9:Destroy
return

; V13: Auto Totem. While fishing it runs between catches (every N catches); while appraising it runs every N tries.
PopTotem:
	if (TotemKey = "")
	{
		LastTotemCount := MinigameCount
		return
	}
	_ptName := "Totem"
	HudSet(7, "Current Task: Using " . _ptName)
	_pd := (TotemPopDelay > 0) ? TotemPopDelay : 2500
	send {lbutton up}
	if (ApprRunning)
	{
		; empty spot above the middle of the screen, so the click does not hit the appraise option
		MouseMove, % Round(A_ScreenWidth * 0.5), % Round(A_ScreenHeight * 0.3)
		Sleep 80
		_rk := ApprItemKey
	}
	else
		_rk := (RodKey = "") ? 1 : RodKey
	send {%TotemKey%}
	if (TotemWait(_pd))
		return
	click
	if (TotemWait(_pd))
		return
	if (_rk != "")
		send {%_rk%}
	TotemWait(600)
	LastTotemCount := MinigameCount
return

; V13: per-color "Default" buttons
DefFish:
	Gui, 1:Default
	GuiControl,, FishColor, 434B5B
	GuiControl,, FishBarColorTolerance, 5
return
DefBarL:
	Gui, 1:Default
	GuiControl,, BarColor, FFFFFF
	GuiControl,, WhiteBarColorTolerance, 15
return
DefApprColor:
	Gui, 1:Default
	Gui, 1:Submit, NoHide
	_ac := MutInfo(ApprTarget)
	_at := MI_tol
	if (IsDarkHex(_ac))
		_at := 28
	GuiControl, 1:, ApprColor, %_ac%
	GuiControl, 1:, ApprTol, %_at%
	gosub, SwatchTick
return
DefGold:
	Gui, 1:Default
	GuiControl,, GoldColor, E3E798
	GuiControl,, GoldTol, 25
return
ApprChosen:
	Gui, 1:Default
	Gui, 1:Submit, NoHide
	_ac := MutInfo(ApprTarget)
	_at := MI_tol
	if (IsDarkHex(_ac))
		_at := 28
	GuiControl, 1:, ApprColor, %_ac%
	GuiControl, 1:, ApprTol, %_at%
	gosub, SwatchTick
	_warn := ""
	if (IsDarkHex(_ac))
		_warn := ApprTarget . " is near-black text. It stops on thick dark text in your result area. Mourned, Shrouded and Boreal all look alike by color, so keep the result area tight on the log line and use Test color match."
	else if (ApprTarget = "Darkened" || ApprTarget = "Scorched" || ApprTarget = "Entrenched" || ApprTarget = "Fallen" || ApprTarget = "Decayed")
		_warn := "The list color for " . ApprTarget . " is only a guess (it is dark or looks different in the game). Click Pick next to Mutation color on the real text in the result log, then use Test color match."
	else if (MI_dist <= 12)
		_warn := ApprTarget . " looks almost the same as " . MI_twin . " in the list, so it may also stop on " . MI_twin . ". For an exact match, appraise by hand until you see " . ApprTarget . " once, then click Pick next to Mutation color on it."
	if (_warn = "")
		_warn := ApprTarget . ": color " . _ac . ", tolerance " . _at
	ToolTip, %_warn%
	SetTimer, ClearTip, -6000
return
DefBarR:
	Gui, 1:Default
	GuiControl,, BarRightColor,
return
DefArrow:
	Gui, 1:Default
	GuiControl,, ArrowColor, 848587
	GuiControl,, ArrowColorTolerance, 6
return

; V13: rod preset dropdown (always visible at the bottom)
RodChosen:
	Gui, 1:Submit, NoHide
	ApplyRod(RodPreset)
	ToolTip, Applied: %RodPreset% (press Save to keep it)
	SetTimer, ClearTip, -1800
return
ClearTip:
	ToolTip
return

; V13: Auto Nuke. Watches for the "Balance The Nuke" gauge (red arcs on both sides) and taps Q / E
; to keep the white needle upright.
NukeCheck:
	if (!AutoNuke || Paused || !WindowWidth)
		return
	NkRedL := "0x180CA1"
	PixelSearch, , , % WindowWidth*0.425, % WindowHeight*0.82, % WindowWidth*0.465, % WindowHeight*0.865, %NkRedL%, 40, Fast
	if ErrorLevel
		return
	PixelSearch, , , % WindowWidth*0.535, % WindowHeight*0.82, % WindowWidth*0.575, % WindowHeight*0.865, %NkRedL%, 40, Fast
	if ErrorLevel
		return
	HudSet(7, "Current Task: Balancing the nuke")
	NkCX := WindowWidth * 0.5
	NkDead := 6 * (WindowWidth / 1346)
	_t0 := A_TickCount
	_gone := 0
	while (A_TickCount - _t0 < 30000)
	{
		PixelSearch, , , % WindowWidth*0.425, % WindowHeight*0.82, % WindowWidth*0.465, % WindowHeight*0.865, %NkRedL%, 40, Fast
		if ErrorLevel
			_gone++
		else
			_gone := 0
		if (_gone > 12)
			break
		PixelSearch, _nx, , % WindowWidth*0.448, % WindowHeight*0.70, % WindowWidth*0.552, % WindowHeight*0.745, 0xFFFFFF, 6, Fast
		if !ErrorLevel
		{
			_off := _nx - NkCX
			if (Abs(_off) > NkDead)
			{
				_key := (_off > 0) ? "q" : "e"
				if (NukeSwap)
					_key := (_key = "q") ? "e" : "q"
				send {%_key% down}
				sleep 45
				send {%_key% up}
			}
		}
		sleep 30
	}
	HudSet(7, "Current Task: Fishing")
return

; V13: sidebar navigation and link buttons
Nav1:
	ShowPage(1)
return
Nav2:
	ShowPage(2)
return
Nav3:
	ShowPage(3)
return
Nav4:
	ShowPage(4)
return
Nav5:
	ShowPage(5)
return
Nav6:
	ShowPage(6)
return

; One-click presets (they only touch the minigame/color fields; press Save to keep them)
PresetAstrea:
	GuiControl,, Control, 0.3
	GuiControl,, FishBarColorTolerance, 10
	GuiControl,, WhiteBarColorTolerance, 8
	GuiControl,, ArrowColorTolerance, 25
	GuiControl,, FishColor, 8F7B59
	GuiControl,, BarColor, D8C55B
	GuiControl,, BarRightColor, 9E59FF
	GuiControl,, ArrowColor, E9D7FE
	GuiControl,, FishOffset, 4
	GuiControl,, BarPad, 10
	GuiControl,, FishLostFrames, 5
	Gui, -AlwaysOnTop
	MsgBox, 0x40040, Preset, Astrea Serenade preset applied. Press Save to keep it., 1.5
	Gui, +AlwaysOnTop
return
PresetStandard:
	GuiControl,, FishBarColorTolerance, 5
	GuiControl,, WhiteBarColorTolerance, 15
	GuiControl,, ArrowColorTolerance, 6
	GuiControl,, FishColor, 434B5B
	GuiControl,, BarColor, FFFFFF
	GuiControl,, BarRightColor,
	GuiControl,, ArrowColor, 848587
	GuiControl,, FishOffset, 0
	GuiControl,, BarPad, 0
	GuiControl,, FishLostFrames, 1
	Gui, -AlwaysOnTop
	MsgBox, 0x40040, Preset, Standard preset applied. Press Save to keep it., 1.5
	Gui, +AlwaysOnTop
return

MinGui:
	SetTimer, FlyAnim, Off
	Gui, 4:Hide
	FlyShown := false
	FlyPos := 0
	FlyTarget := false
	Gui, 1:Minimize
return

; Decides whether the flyout should be open: mouse over the rail, or over the card itself.
HoverCheck:
	if (!WinExist("ahk_id " . MainHwnd))
		return
	CoordMode, Mouse, Screen
	MouseGetPos, hvX, hvY, hvWin
	WinGetPos, hvWX, hvWY, hvWW, hvWH, ahk_id %MainHwnd%
	hvRX := hvX - hvWX
	hvRY := hvY - hvWY
	hvOnRail := (hvWin + 0 = MainHwnd + 0) && hvRX >= 0 && hvRX < 76 && hvRY >= 0 && hvRY < hvWH
	hvOnCard := FlyShown && (hvWin + 0 = FlyHwnd + 0)
	hvWant := (hvOnRail || hvOnCard) ? true : false
	if (hvWant != FlyTarget)
	{
		FlyTarget := hvWant
		SetTimer, FlyAnim, 15
	}
return

; Eases the flyout open/closed: it grows out of the rail (width reveal) while fading in.
FlyAnim:
	if (FlyTarget)
		FlyPos += (1 - FlyPos) * 0.4 + 0.02
	else
		FlyPos -= FlyPos * 0.4 + 0.02
	if (FlyPos >= 0.995)
		FlyPos := 1
	if (FlyPos <= 0.005)
		FlyPos := 0
	if (FlyPos > 0 && !FlyShown)
	{
		WinGetPos, flX, flY, , , ahk_id %MainHwnd%
		flX += 8
		flY += 8
		Gui, 4:Show, x%flX% y%flY% w190 h380 NoActivate
		FlyShown := true
	}
	flW := Round(56 + 134 * FlyPos)
	flA := Round(70 + 185 * FlyPos)
	WinSet, Region, 0-0 W%flW% H380 R56-56, ahk_id %FlyHwnd%
	WinSet, Transparent, %flA%, ahk_id %FlyHwnd%
	if (FlyPos = 0)
	{
		Gui, 4:Hide
		FlyShown := false
		SetTimer, FlyAnim, Off
	}
	else if (FlyPos = 1 && FlyTarget)
		SetTimer, FlyAnim, Off
return

; --- floating control bar (shown over Roblox once the macro is launched) ---
PanelStart:
	if (MacroStarted)
		return
	WinActivate, ahk_exe RobloxPlayerBeta.exe
	WinWaitActive, ahk_exe RobloxPlayerBeta.exe, , 2
	goto StartCalculation
return

PanelPause:
	gosub, TogglePause
return

PanelStop:
	send {lbutton up}
	send {rbutton up}
	Reload
return

LinkDiscord:
	Run, https://discord.com/invite/mangos
return
LinkSetup:
	Run, https://discord.com/channels/1322430437536170037/1323672910640185415
return
LinkGuide:
	Run, https://docs.google.com/document/d/1V2ahBQhzkFwZgpPdOJz0qpVSXPwTyQ92uIGbeyUILac/edit?usp=sharing
return


; Save settings
SaveSettings:
	Gui, Submit, NoHide
    if (DropItem = "")
        SettingsFileName := A_ScriptDir . "\default.ini"
    else
        SettingsFileName := A_ScriptDir . "\" . DropItem . ".ini"
    
    FileAppend, , %SettingsFileName%  ; Create the file if it doesn't exist

    IniWrite, %AutoLowerGraphics%, %SettingsFileName%, General, AutoLowerGraphics
    IniWrite, %AutoZoomInCamera%, %SettingsFileName%, General, AutoZoomInCamera
	; AutoEnableCameraMode is deprecated/disabled: do not save
    IniWrite, %AutoLookDownCamera%, %SettingsFileName%, General, AutoLookDownCamera
    IniWrite, %AutoBlurCamera%, %SettingsFileName%, General, AutoBlurCamera

    IniWrite, %RestartDelay%, %SettingsFileName%, General, RestartDelay
    IniWrite, %HoldRodCastDuration%, %SettingsFileName%, General, HoldRodCastDuration
    IniWrite, %WaitForBobberDelay%, %SettingsFileName%, General, WaitForBobberDelay
	IniWrite, %BaitDelay%, %SettingsFileName%, General, BaitDelay
	IniWrite, %Sera%, %SettingsFileName%, General, Sera

    IniWrite, %ShakeMode%, %SettingsFileName%, Shake, ShakeMode
    IniWrite, %ShakeFailsafe%, %SettingsFileName%, Shake, ShakeFailsafe

	IniWrite, %ClickShakeColorTolerance%, %SettingsFileName%, Shake, ClickShakeColorTolerance
	IniWrite, %ClickScanDelay%, %SettingsFileName%, Shake, ClickScanDelay

    IniWrite, %Control%, %SettingsFileName%, Minigame, Control
    IniWrite, %FishBarColorTolerance%, %SettingsFileName%, Minigame, FishBarColorTolerance
    IniWrite, %WhiteBarColorTolerance%, %SettingsFileName%, Minigame, WhiteBarColorTolerance
    IniWrite, %ArrowColorTolerance%, %SettingsFileName%, Minigame, ArrowColorTolerance

    IniWrite, %ScanDelay%, %SettingsFileName%, Minigame, ScanDelay
    IniWrite, %SideBarRatio%, %SettingsFileName%, Minigame, SideBarRatio
    IniWrite, %SideDelay%, %SettingsFileName%, Minigame, SideDelay

    IniWrite, %StableRightMultiplier%, %SettingsFileName%, Minigame, StableRightMultiplier
    IniWrite, %StableRightDivision%, %SettingsFileName%, Minigame, StableRightDivision
    IniWrite, %StableLeftMultiplier%, %SettingsFileName%, Minigame, StableLeftMultiplier
    IniWrite, %StableLeftDivision%, %SettingsFileName%, Minigame, StableLeftDivision

    IniWrite, %UnstableRightMultiplier%, %SettingsFileName%, Minigame, UnstableRightMultiplier
    IniWrite, %UnstableRightDivision%, %SettingsFileName%, Minigame, UnstableRightDivision
    IniWrite, %UnstableLeftMultiplier%, %SettingsFileName%, Minigame, UnstableLeftMultiplier
	IniWrite, %UnstableLeftDivision%, %SettingsFileName%, Minigame, UnstableLeftDivision
	
	IniWrite, %RightAnkleBreakMultiplier%, %SettingsFileName%, Minigame, RightAnkleBreakMultiplier
	IniWrite, %LeftAnkleBreakMultiplier%, %SettingsFileName%, Minigame, LeftAnkleBreakMultiplier

	IniWrite, %FishColor%, %SettingsFileName%, Minigame, FishColor
	IniWrite, %BarColor%, %SettingsFileName%, Minigame, BarColor
	IniWrite, %BarRightColor%, %SettingsFileName%, Minigame, BarRightColor
	IniWrite, %ArrowColor%, %SettingsFileName%, Minigame, ArrowColor
	IniWrite, %FishOffset%, %SettingsFileName%, Minigame, FishOffset
	IniWrite, %BarPad%, %SettingsFileName%, Minigame, BarPad
	IniWrite, %FishLostFrames%, %SettingsFileName%, Minigame, FishLostFrames
	IniWrite, %AutoFeed%, %SettingsFileName%, General, AutoFeed
	IniWrite, %AutoNuke%, %SettingsFileName%, General, AutoNuke
	IniWrite, %AutoTotem%, %SettingsFileName%, Utilities, AutoTotem
	IniWrite, %TotemKey%, %SettingsFileName%, Utilities, TotemKey
	IniWrite, %RodKey%, %SettingsFileName%, Utilities, RodKey
	IniWrite, %TotemCatches%, %SettingsFileName%, Utilities, TotemCatches
	IniWrite, %TotemPopDelay%, %SettingsFileName%, Utilities, TotemPopDelay
	IniWrite, %ApprTarget%, %SettingsFileName%, Tools, ApprTarget
	IniWrite, %ApprColor%, %SettingsFileName%, Tools, ApprColor
	IniWrite, %ApprTol%, %SettingsFileName%, Tools, ApprTol
	IniWrite, %GoldColor%, %SettingsFileName%, Tools, GoldColor
	IniWrite, %GoldTol%, %SettingsFileName%, Tools, GoldTol
	IniWrite, %PriceArea%, %SettingsFileName%, Tools, PriceArea
	IniWrite, %LogArea%, %SettingsFileName%, Tools, LogArea
	IniWrite, %ApprDelay%, %SettingsFileName%, Tools, ApprDelay
	IniWrite, %ApprMax%, %SettingsFileName%, Tools, ApprMax
	IniWrite, %ApprTotem%, %SettingsFileName%, Tools, ApprTotem
	IniWrite, %ApprTotemTries%, %SettingsFileName%, Tools, ApprTotemTries
	IniWrite, %ApprItemKey%, %SettingsFileName%, Tools, ApprItemKey
	IniWrite, %NukeSwap%, %SettingsFileName%, General, NukeSwap
	
    ; Done
	Gui, -AlwaysOnTop
	MsgBox, 0x40040, Saved, Settings saved successfully as %SettingsFileName% !, 0.8
	Gui, +AlwaysOnTop
Return

; Load settings
LoadSettings:
	Gui, 1:Submit, NoHide
	IniRead, lAutoLowerGraphics, %SettingsFileName%, General, AutoLowerGraphics
	IniRead, lAutoZoomInCamera, %SettingsFileName%, General, AutoZoomInCamera
	; Force disabled
	lAutoEnableCameraMode := false
	IniRead, lAutoLookDownCamera, %SettingsFileName%, General, AutoLookDownCamera
	lAutoBlurCamera := false

	IniRead, lRestartDelay, %SettingsFileName%, General, RestartDelay
	IniRead, lHoldRodCastDuration, %SettingsFileName%, General, HoldRodCastDuration
	IniRead, lWaitForBobberDelay, %SettingsFileName%, General, WaitForBobberDelay
	IniRead, lBaitDelay, %SettingsFileName%, General, BaitDelay
	IniRead, lSera, %SettingsFileName%, General, Sera

	IniRead, lShakeMode, %SettingsFileName%, Shake, ShakeMode
	IniRead, lShakeFailsafe, %SettingsFileName%, Shake, ShakeFailsafe

	IniRead, lClickShakeColorTolerance, %SettingsFileName%, Shake, ClickShakeColorTolerance
	IniRead, lClickScanDelay, %SettingsFileName%, Shake, ClickScanDelay

	IniRead, lControl, %SettingsFileName%, Minigame, Control
	IniRead, lFishBarColorTolerance, %SettingsFileName%, Minigame, FishBarColorTolerance
	IniRead, lWhiteBarColorTolerance, %SettingsFileName%, Minigame, WhiteBarColorTolerance
	IniRead, lArrowColorTolerance, %SettingsFileName%, Minigame, ArrowColorTolerance

	IniRead, lScanDelay, %SettingsFileName%, Minigame, ScanDelay
	IniRead, lSideBarRatio, %SettingsFileName%, Minigame, SideBarRatio
	IniRead, lSideDelay, %SettingsFileName%, Minigame, SideDelay

	IniRead, lStableRightMultiplier, %SettingsFileName%, Minigame, StableRightMultiplier
	IniRead, lStableRightDivision, %SettingsFileName%, Minigame, StableRightDivision
	IniRead, lStableLeftMultiplier, %SettingsFileName%, Minigame, StableLeftMultiplier
	IniRead, lStableLeftDivision, %SettingsFileName%, Minigame, StableLeftDivision

	IniRead, lUnstableRightMultiplier, %SettingsFileName%, Minigame, UnstableRightMultiplier
	IniRead, lUnstableRightDivision, %SettingsFileName%, Minigame, UnstableRightDivision
	IniRead, lUnstableLeftMultiplier, %SettingsFileName%, Minigame, UnstableLeftMultiplier
	IniRead, lUnstableLeftDivision, %SettingsFileName%, Minigame, UnstableLeftDivision

	IniRead, lRightAnkleBreakMultiplier, %SettingsFileName%, Minigame, RightAnkleBreakMultiplier
	IniRead, lLeftAnkleBreakMultiplier, %SettingsFileName%, Minigame, LeftAnkleBreakMultiplier

	IniRead, lFishColor, %SettingsFileName%, Minigame, FishColor
	IniRead, lBarColor, %SettingsFileName%, Minigame, BarColor
	IniRead, lBarRightColor, %SettingsFileName%, Minigame, BarRightColor
	IniRead, lArrowColor, %SettingsFileName%, Minigame, ArrowColor
	IniRead, lFishOffset, %SettingsFileName%, Minigame, FishOffset
	IniRead, lBarPad, %SettingsFileName%, Minigame, BarPad
	IniRead, lFishLostFrames, %SettingsFileName%, Minigame, FishLostFrames
	IniRead, lAutoFeed, %SettingsFileName%, General, AutoFeed
	IniRead, lAutoNuke, %SettingsFileName%, General, AutoNuke
	IniRead, lAutoTotem, %SettingsFileName%, Utilities, AutoTotem
	IniRead, lTotemKey, %SettingsFileName%, Utilities, TotemKey
	IniRead, lRodKey, %SettingsFileName%, Utilities, RodKey
	IniRead, lTotemCatches, %SettingsFileName%, Utilities, TotemCatches
	IniRead, lTotemPopDelay, %SettingsFileName%, Utilities, TotemPopDelay
	IniRead, lApprTarget, %SettingsFileName%, Tools, ApprTarget
	IniRead, lApprColor, %SettingsFileName%, Tools, ApprColor
	IniRead, lApprTol, %SettingsFileName%, Tools, ApprTol
	IniRead, lGoldColor, %SettingsFileName%, Tools, GoldColor
	IniRead, lGoldTol, %SettingsFileName%, Tools, GoldTol
	IniRead, lPriceArea, %SettingsFileName%, Tools, PriceArea
	IniRead, lLogArea, %SettingsFileName%, Tools, LogArea
	IniRead, lApprDelay, %SettingsFileName%, Tools, ApprDelay
	IniRead, lApprMax, %SettingsFileName%, Tools, ApprMax
	IniRead, lApprTotem, %SettingsFileName%, Tools, ApprTotem
	IniRead, lApprTotemTries, %SettingsFileName%, Tools, ApprTotemTries
	IniRead, lApprItemKey, %SettingsFileName%, Tools, ApprItemKey
	IniRead, lNukeSwap, %SettingsFileName%, General, NukeSwap

	; V13: a key that is missing from the file keeps its current value (instead of turning into "ERROR").
	; That also lets a config file contain only some settings, like AstreaSerenade.ini.
	Loop, Parse, KeyList, |
	{
		_k := A_LoopField
		if (l%_k% = "ERROR")
			l%_k% := %_k%
	}

	; Update GUI
	if FileExist(SettingsFileName) {
	Gui, Submit, NoHide
	GuiControl,, AutoLowerGraphics, %lAutoLowerGraphics%
	GuiControl,, AutoZoomInCamera, %lAutoZoomInCamera%
	; Keep checkbox disabled and unchecked
	GuiControl,, AutoEnableCameraMode, 0
	AutoEnableCameraMode := false
	GuiControl,, AutoLookDownCamera, %lAutoLookDownCamera%
	GuiControl,, AutoBlurCamera, 0

	GuiControl,, RestartDelay, %lRestartDelay%
	GuiControl,, HoldRodCastDuration, %lHoldRodCastDuration%
	GuiControl,, WaitForBobberDelay, %lWaitForBobberDelay%
	GuiControl,, BaitDelay, %lBaitDelay%
	GuiControl,, Sera, %lSera%
	GuiControl,Choose, ShakeMode, %lShakeMode%
	GuiControl,, ShakeFailsafe, %lShakeFailsafe%

	GuiControl,, ClickShakeColorTolerance, %lClickShakeColorTolerance%
	GuiControl,, ClickScanDelay, %lClickScanDelay%

	GuiControl,, Control, %lControl%
	GuiControl,, FishBarColorTolerance, %lFishBarColorTolerance%
	GuiControl,, WhiteBarColorTolerance, %lWhiteBarColorTolerance%
	GuiControl,, ArrowColorTolerance, %lArrowColorTolerance%

	GuiControl,, ScanDelay, %lScanDelay%
	GuiControl,, SideBarRatio, %lSideBarRatio%
	GuiControl,, SideDelay, %lSideDelay%

	GuiControl,, StableRightMultiplier, %lStableRightMultiplier%
	GuiControl,, StableRightDivision, %lStableRightDivision%
	GuiControl,, StableLeftMultiplier, %lStableLeftMultiplier%
	GuiControl,, StableLeftDivision, %lStableLeftDivision%

	GuiControl,, UnstableRightMultiplier, %lUnstableRightMultiplier%
	GuiControl,, UnstableRightDivision, %lUnstableRightDivision%
	GuiControl,, UnstableLeftMultiplier, %lUnstableLeftMultiplier%
	GuiControl,, UnstableLeftDivision, %lUnstableLeftDivision%

	GuiControl,, RightAnkleBreakMultiplier, %lRightAnkleBreakMultiplier%
	GuiControl,, LeftAnkleBreakMultiplier, %lLeftAnkleBreakMultiplier%

	GuiControl,, FishColor, %lFishColor%
	GuiControl,, BarColor, %lBarColor%
	GuiControl,, BarRightColor, %lBarRightColor%
	GuiControl,, ArrowColor, %lArrowColor%
	GuiControl,, FishOffset, %lFishOffset%
	GuiControl,, BarPad, %lBarPad%
	GuiControl,, FishLostFrames, %lFishLostFrames%
	GuiControl,, AutoFeed, %lAutoFeed%
	GuiControl,, AutoNuke, %lAutoNuke%
	GuiControl,, AutoTotem, %lAutoTotem%
	GuiControl,, TotemKey, %lTotemKey%
	GuiControl,, RodKey, %lRodKey%
	GuiControl,, TotemCatches, %lTotemCatches%
	GuiControl,, TotemPopDelay, %lTotemPopDelay%
	if (lApprTarget = "Mourned" && (lApprColor = "EAEAEC" || lApprColor = "" || lApprColor = "ERROR"))
	{
		lApprColor := "0A1427"
		lApprTol := 28
	}
	GuiControl, ChooseString, ApprTarget, %lApprTarget%
	GuiControl,, ApprColor, %lApprColor%
	GuiControl,, ApprTol, %lApprTol%
	GuiControl,, GoldColor, %lGoldColor%
	GuiControl,, GoldTol, %lGoldTol%
	GuiControl,, PriceArea, %lPriceArea%
	GuiControl,, LogArea, %lLogArea%
	GuiControl,, ApprDelay, %lApprDelay%
	GuiControl,, ApprMax, %lApprMax%
	GuiControl,, ApprTotem, %lApprTotem%
	GuiControl,, ApprTotemTries, %lApprTotemTries%
	GuiControl,, ApprItemKey, %lApprItemKey%
	GuiControl,, NukeSwap, %lNukeSwap%
	
		if (!SilentLoad) {
			Gui, -AlwaysOnTop
			MsgBox, 0x40040, Loaded, Loaded %SettingsFileName% !, 0.8
			Gui, +AlwaysOnTop
		}
	} else {
		if (!SilentLoad) {
			Gui, -AlwaysOnTop
			MsgBox, 0x40030, Loaded, Settings failed to load.
			Gui, +AlwaysOnTop
		}
	}
if (!SilentLoad) {
    goto, SaveSettings
}
Return

ExitScript:
	MacroActive := false
	ExitApp
Return

GuiClose:
ExitApp

;====================================================================================================;
Launch:
; V13: Submit (instead of just Hide) so the macro uses the values shown in the GUI,
; even if you didn't press Save after loading a config
Gui, Submit
	SetTimer, HoverCheck, Off
	SetTimer, SwatchTick, Off
	SetTimer, FlyAnim, Off
	Gui, 4:Hide
	MacroActive := true
	IniRead, lAutoLowerGraphics, %SettingsFileName%, General, AutoLowerGraphics
	IniRead, lAutoZoomInCamera, %SettingsFileName%, General, AutoZoomInCamera
	; Force disabled
	lAutoEnableCameraMode := false
	AutoEnableCameraMode := false
	IniRead, lAutoLookDownCamera, %SettingsFileName%, General, AutoLookDownCamera
	lAutoBlurCamera := false
	IniRead, lRestartDelay, %SettingsFileName%, General, RestartDelay
	IniRead, lHoldRodCastDuration, %SettingsFileName%, General, HoldRodCastDuration
	IniRead, lWaitForBobberDelay, %SettingsFileName%, General, WaitForBobberDelay
	IniRead, lBaitDelay, %SettingsFileName%, General, BaitDelay
	IniRead, lSera, %SettingsFileName%, General, Sera

	IniRead, lShakeMode, %SettingsFileName%, Shake, ShakeMode
	; thanks @sai.kyo
	IniRead, lShakeFailsafe, %SettingsFileName%, Shake, ShakeFailsafe

	IniRead, lClickShakeColorTolerance, %SettingsFileName%, Shake, ClickShakeColorTolerance
	IniRead, lClickScanDelay, %SettingsFileName%, Shake, ClickScanDelay

	IniRead, lControl, %SettingsFileName%, Minigame, Control
	IniRead, lFishBarColorTolerance, %SettingsFileName%, Minigame, FishBarColorTolerance
	IniRead, lWhiteBarColorTolerance, %SettingsFileName%, Minigame, WhiteBarColorTolerance
	IniRead, lArrowColorTolerance, %SettingsFileName%, Minigame, ArrowColorTolerance

	IniRead, lScanDelay, %SettingsFileName%, Minigame, ScanDelay
	IniRead, lSideBarRatio, %SettingsFileName%, Minigame, SideBarRatio
	IniRead, lSideDelay, %SettingsFileName%, Minigame, SideDelay

	IniRead, lStableRightMultiplier, %SettingsFileName%, Minigame, StableRightMultiplier
	IniRead, lStableRightDivision, %SettingsFileName%, Minigame, StableRightDivision
	IniRead, lStableLeftMultiplier, %SettingsFileName%, Minigame, StableLeftMultiplier
	IniRead, lStableLeftDivision, %SettingsFileName%, Minigame, StableLeftDivision

	IniRead, lUnstableRightMultiplier, %SettingsFileName%, Minigame, UnstableRightMultiplier
	IniRead, lUnstableRightDivision, %SettingsFileName%, Minigame, UnstableRightDivision
	IniRead, lUnstableLeftMultiplier, %SettingsFileName%, Minigame, UnstableLeftMultiplier
	IniRead, lUnstableLeftDivision, %SettingsFileName%, Minigame, UnstableLeftDivision
	
	IniRead, lRightAnkleBreakMultiplier, %SettingsFileName%, Minigame, RightAnkleBreakMultiplier
	IniRead, lLeftAnkleBreakMultiplier, %SettingsFileName%, Minigame, LeftAnkleBreakMultiplier
	
if (ShakeMode != "Click")
	ShakeMode := "Click"
;====================================================================================================;

WinActivate, Roblox
if WinActive("ahk_exe RobloxPlayerBeta.exe") || WinActive("ahk_exe eurotruck2.exe")
	{
	WinMaximize, Roblox
	}
else
	{
	MsgBox, 0x40030, Error, Make sure you are using the Roblox Player (not from Microsoft)
	exitapp
	}

if (A_ScreenDPI != 96) {
    MsgBox, 0x40030, Error, Display Scale is not set to 100.`nPress the Windows key > Find "Change the resolution of the display" > Set the Scale to 100
	exitapp
}

;====================================================================================================;

send {lbutton up}
send {rbutton up}
send {shift up}

ShowControlPanel()

;====================================================================================================;

Calculations:
WinGetActiveStats, Title, WindowWidth, WindowHeight, WindowLeft, WindowTop

CameraCheckLeft := WindowWidth/2.8444
CameraCheckRight := WindowWidth/1.5421
CameraCheckTop := WindowHeight/1.28
CameraCheckBottom := WindowHeight

ClickShakeLeft := WindowWidth/4
ClickShakeRight := WindowWidth/1.2736
ClickShakeTop := WindowHeight/9
ClickShakeBottom := WindowHeight/1.3409

FeedLeft := WindowWidth/6
FeedRight := WindowWidth*0.85
FeedTop := WindowHeight*0.7
FeedBottom := WindowHeight
FishBarLeft := WindowWidth/3.3160
FishBarRight := WindowWidth/1.4317
FishBarTop := WindowHeight/1.1871
FishBarBottom := WindowHeight/1.1512

ProgressAreaLeft := WindowWidth/2.55
ProgressAreaRight := WindowWidth/1.63
ProgressAreaTop := WindowHeight/1.13
ProgressAreaBottom := WindowHeight/1.08

FishBarTooltipHeight := WindowHeight/1.0626

; Thanks Lunar res calculation
ResolutionScaling := WindowWidth / (WindowWidth * 2.37)

LookDownX := WindowWidth/2
LookDownY := WindowHeight/4

runtimeS := 0
runtimeM := 0
runtimeH := 0
PixelScaling := 1034/(FishBarRight-FishBarLeft)

; V13: padded search area, plus color conversion (settings use RGB hex; PixelSearch wants BGR)
if BarPad is not number
	BarPad := 0
if FishOffset is not number
	FishOffset := 0
if FishLostFrames is not integer
	FishLostFrames := 1
if (FishLostFrames < 1)
	FishLostFrames := 1
SearchLeft := FishBarLeft - BarPad
SearchRight := FishBarRight + BarPad
FishColorBGR := RGBtoBGR(FishColor)
BarColorBGR := RGBtoBGR(BarColor)
ArrowColorBGR := RGBtoBGR(ArrowColor)
BarRightColorBGR := RGBtoBGR(BarRightColor)
if (Trim(BarRightColor) = "")
	BarRightColorBGR := ""
if (FishColorBGR = "" || BarColorBGR = "" || ArrowColorBGR = "" || (Trim(BarRightColor) != "" && BarRightColorBGR = ""))
	{
	MsgBox, 0x40030, Error, Colors must be 6 hex digits like 8F7B59 (RGB). Check the Minigame page.
	exitapp
	}

TooltipX := WindowWidth/20
Tooltip1 := (WindowHeight/2)-(20*9)
Tooltip2 := (WindowHeight/2)-(20*8)
Tooltip3 := (WindowHeight/2)-(20*7)
Tooltip4 := (WindowHeight/2)-(20*6)
Tooltip5 := (WindowHeight/2)-(20*5)
Tooltip6 := (WindowHeight/2)-(20*4)
Tooltip7 := (WindowHeight/2)-(20*3)
Tooltip8 := (WindowHeight/2)-(20*2)
Tooltip9 := (WindowHeight/2)-(20*1)
Tooltip10 := (WindowHeight/2)
Tooltip11 := (WindowHeight/2)+(20*1)
Tooltip12 := (WindowHeight/2)+(20*2)
Tooltip13 := (WindowHeight/2)+(20*3)
Tooltip14 := (WindowHeight/2)+(20*4)
Tooltip15 := (WindowHeight/2)+(20*5)
Tooltip16 := (WindowHeight/2)+(20*6)
Tooltip17 := (WindowHeight/2)+(20*7)
Tooltip18 := (WindowHeight/2)+(20*8)
Tooltip19 := (WindowHeight/2)+(20*9)
Tooltip20 := (WindowHeight/2)+(20*10)

CreateHud()
SplitPath, SettingsFileName, FileNameNoExt
StringTrimRight, FileNameNoExt, FileNameNoExt, 4
HudSet(1, "Edited by jojohamed (based on AsphaltCake)")
HudSet(2, "Fisch Macro V13 - Config: " . FileNameNoExt)
HudSet(3, "Runtime: 0h 0m 0s")

HudSet(4, "Press ""P"" to Start")
HudSet(5, "Press ""O"" to Reload")
HudSet(6, "Press ""M"" to Exit")

if (AutoLowerGraphics == true)
	{
	HudSet(8, "AutoLowerGraphics: true")
	}
else
	{
	HudSet(8, "AutoLowerGraphics: false")
	}
	
if (AutoEnableCameraMode == true)
	{
	HudSet(9, "AutoEnableCameraMode: true")
	}
else
	{
	HudSet(9, "AutoEnableCameraMode: false")
	}
	
if (AutoZoomInCamera == true)
	{
	HudSet(10, "AutoZoomInCamera: true")
	}
else
	{
	HudSet(10, "AutoZoomInCamera: false")
	}
	
if (AutoLookDownCamera == true)
	{
	HudSet(11, "AutoLookDownCamera: true")
	}
else
	{
	HudSet(11, "AutoLookDownCamera: false")
	}
	
if (AutoBlurCamera == true)
	{
	HudSet(12, "AutoBlurCamera: true")
	}
else
	{
	HudSet(12, "AutoBlurCamera: false")
	}

; Navigation Key tooltip removed

if (ShakeMode == "Click")
	{
	HudSet(16, "Shake Mode: ""Click""")
	}
else
	{
	HudSet(16, "Shake Mode: ""Navigation""")
	}
return

;====================================================================================================;

; Thanks Lunar
runtime:
    runtimeS++
    if (runtimeS >= 60)
    {
        runtimeS := 0
        runtimeM++
    }
    if (runtimeM >= 60)
    {
        runtimeM := 0
        runtimeH++
    }

    HudSet(3, "Runtime: " . runtimeH . "h " . runtimeM . "m " . runtimeS . "s  |  Caught: " . MinigameCount . "  Lost: " . LostCount)

    if (WinExist("ahk_exe RobloxPlayerBeta.exe") || WinExist("ahk_exe eurotruck2.exe")) {
        ; V13: was "||" which is always true, so it re-activated the window every second
        if (!WinActive("ahk_exe RobloxPlayerBeta.exe") && !WinActive("ahk_exe eurotruck2.exe")) {
            WinActivate
        }
    }
    else {
        exitapp
    }
return

;====================================================================================================;

; Stop keys while Auto Appraisal or a Pick is running (keys still pass through to the game)
#If (ApprRunning)
~o::ApprStop := true
~End::ApprStop := true
#If

; Hotkeys only active when macro is running
#If (!WinActive("ahk_class AutoHotkeyGUI") && MacroActive)
$o::
	Reload
return
$m::
	ExitApp
return
$p:: goto StartCalculation
; V13: pause / resume
$n::
	gosub, TogglePause
return
$k::
	gosub, ToggleSearchArea
return
#If

TogglePause:
	if (!MacroStarted)
		return
	Paused := !Paused
	if (Paused)
		{
		send {lbutton up}
		send {rbutton up}
		HudSet(13, "PAUSED - press ""N"" or Resume to continue")
		GuiControl, 2:, Btn_PanelPause, Resume  (N)
		}
	else
		{
		HudSet(13, "N = Pause/Resume    K = Show search area")
		GuiControl, 2:, Btn_PanelPause, Pause  (N)
		}
return

; V13: draws a purple frame around the area the macro searches, so you can check it lines up with the bar
ToggleSearchArea:
	if (AreaShown)
		{
		Gui, 5:Destroy
		AreaShown := false
		return
		}
	saX := Round(WindowLeft + SearchLeft - 2)
	saY := Round(WindowTop + FishBarTop - 2)
	saW := Round(SearchRight - SearchLeft) + 4
	saH := Round(FishBarBottom - FishBarTop) + 4
	saW2 := saW - 2
	saH2 := saH - 2
	Gui, 5:+AlwaysOnTop -Caption +ToolWindow +E0x80020 +E0x08000000 +HwndAreaHwnd
	Gui, 5:Color, 010101
	Gui, 5:Add, Text, x0 y0 w%saW% h2 Background%ACCENT%
	Gui, 5:Add, Text, x0 y%saH2% w%saW% h2 Background%ACCENT%
	Gui, 5:Add, Text, x0 y0 w2 h%saH% Background%ACCENT%
	Gui, 5:Add, Text, x%saW2% y0 w2 h%saH% Background%ACCENT%
	Gui, 5:Show, x%saX% y%saY% w%saW% h%saH% NoActivate
	WinSet, TransColor, 010101, ahk_id %AreaHwnd%
	AreaShown := true
return

StartCalculation:
;====================================================================================================;

gosub, Calculations
settimer, runtime, 1000

; V13: state for pause and the minigame counter
MacroStarted := true
GuiControl, 2:, Btn_PanelStart, Running
Paused := false
MinigameCount := 0
LastTotemCount := 0
MacroStartTick := A_TickCount
SetTimer, NukeCheck, 80
HudSet(13, "N = Pause/Resume    K = Show search area")

HudSet(4, "Press ""O"" to Reload")
HudSet(5, "Press ""M"" to Exit")
HudSet(6, "Do NOT use Roblox in Fullscreen")
HudSet(10, "")
HudSet(11, "")
HudSet(12, "")
HudSet(14, "")
HudSet(16, "")

; Navigation mode removed; no special handling

HudSet(7, "Current Task: AutoLowerGraphics")
HudSet(9, "F10 Count: 0/20")
f10counter := 0
if (AutoLowerGraphics == true)
	{
	send {shift}
	HudSet(8, "Action: Press Shift")
	sleep 50
	send {shift down}
	HudSet(8, "Action: Hold Shift")
	sleep 50
	loop, 20
		{
		f10counter++
		HudSet(9, "F10 Count: " . f10counter . "/20")
		send {f10}
		HudSet(8, "Action: Press F10")
		sleep 50
		}
	send {shift up}
	HudSet(8, "Action: Release Shift")
	sleep 50
	}

HudSet(7, "Current Task: AutoZoomInCamera")
HudSet(9, "Scroll In: 0/20")
HudSet(10, "Scroll Out: 0/1")
scrollcounter := 0
if (AutoZoomInCamera == true)
	{
	sleep 50
	loop, 20
		{
		scrollcounter++
		HudSet(9, "Scroll In: " . scrollcounter . "/20")
		send {wheelup}
		HudSet(8, "Action: Scroll In")
		sleep 50
		}
	send {wheeldown}
	HudSet(10, "Scroll Out: 1/1")
	HudSet(8, "Action: Scroll Out")
	sleep 50
	}

RestartMacro:
sleep 100
if (AutoTotem == true && TotemCatches > 0 && (MinigameCount - LastTotemCount) >= TotemCatches)
	gosub, PopTotem
if (AutoBlurCamera == true)
	{
		if (EndMinigame == true)
		{
			send ``
		}
	}
HudSet(10, "")

HudSet(7, "Current Task: AutoEnableCameraMode")
HudSet(9, "Right Count: 0/10")
rightcounter := 0
if (AutoEnableCameraMode == true)
	{
	PixelSearch, , , CameraCheckLeft, CameraCheckTop, CameraCheckRight, CameraCheckBottom, 0xFFFFFF, 0, Fast
	if !ErrorLevel
		{
		sleep 50
		; ; NavigationKey usage removed; keeping simple key presses only
		; send {2}
		HudSet(8, "Action: Presss 2")
		sleep 50
		send {1}
		HudSet(8, "Action: Press 1")
		sleep 50
		loop, 10
			{
			rightcounter++
			HudSet(9, "Right Count: " . rightcounter . "/10")
			send {right}
			HudSet(8, "Action: Press Right")
			sleep 150
			}
		send {enter}
		HudSet(8, "Action: Press Enter")
		sleep 50
		}
	}

HudSet(9, "")
HudSet(7, "Current Task: AutoLookDownCamera")
if (AutoLookDownCamera == true)
	{
	send {rbutton up}
	sleep 50
	mousemove, LookDownX, LookDownY
	HudSet(8, "Action: Position Mouse")
	sleep 50
	send {rbutton down}
	HudSet(8, "Action: Hold Right Click")
	sleep 50
	DllCall("mouse_event", "UInt", 0x01, "UInt", 0, "UInt", 10000)
	HudSet(8, "Action: Move Mouse Down")
	sleep 50
	send {rbutton up}
	HudSet(8, "Action: Release Right Click")
	sleep 50
	mousemove, LookDownX, LookDownY
	HudSet(8, "Action: Position Mouse")
	sleep 50
	}
	
HudSet(7, "Current Task: AutoBlurCamera")
if (AutoBlurCamera == true)
	{
	sleep 50
	send ``
	HudSet(8, "Action: Press ``")
	sleep 50
	}

HudSet(7, "Current Task: Casting Rod")
send {lbutton down}
HudSet(8, "Action: Casting For " . HoldRodCastDuration . "ms")
sleep %HoldRodCastDuration%
send {lbutton up}
HudSet(8, "Action: Waiting For Bobber (" . WaitForBobberDelay . "ms)")
sleep %WaitForBobberDelay%

goto ClickShakeMode

;====================================================================================================;

ClickShakeFailsafe:
if (Paused)
	return
ClickFailsafeCount++
HudSet(14, "Failsafe: " . ClickFailsafeCount . "/" . ShakeFailsafe)
if (ClickFailsafeCount >= ShakeFailsafe)
	{
	settimer, ClickShakeFailsafe, off
	ForceReset := true
	}
return

ClickShakeMode:

HudSet(7, "Current Task: Shaking")
HudSet(8, "Looking for White pixels")
HudSet(9, "Click X: None")
HudSet(10, "Click Y: None")
HudSet(11, "Click Count: 0")

HudSet(14, "Failsafe: 0/" . ShakeFailsafe)

ClickFailsafeCount := 0
ClickCount := 0
ClickShakeRepeatBypassCounter := 0
MemoryX := 0
MemoryY := 0
LastClickTick := 0
ForceReset := false

settimer, ClickShakeFailsafe, 1000

ClickShakeModeRedo:
if (ForceReset == true)
	{
	LostCount++
	HudSet(11, "")
	HudSet(12, "")
	HudSet(14, "")
	goto RestartMacro
	}
while (Paused)
	{
	send {lbutton up}
	sleep 100
	}
sleep %ClickScanDelay%
PixelSearch, , , SearchLeft, FishBarTop, SearchRight, FishBarBottom, %FishColorBGR%, %FishBarColorTolerance%, Fast
if !ErrorLevel
	{
	settimer, ClickShakeFailsafe, off
	HudSet(9, "")
	HudSet(11, "")
	HudSet(12, "")
	HudSet(14, "")
	goto BarMinigame
	}
else
	{
	PixelSearch, ClickX, ClickY, %ClickShakeLeft%, %ClickShakeTop%, %ClickShakeRight%, %ClickShakeBottom%, 0xFFFFFF, %ClickShakeColorTolerance%, Fast
	if !ErrorLevel
		{
		; V13: look again (a few times) before clicking, so one stray white pixel (sun, foam) is ignored
		; and the click lands on the real, steady SHAKE text
		_seen := 0
		Loop, 3
			{
			sleep 12
			PixelSearch, ClickX2, ClickY2, %ClickShakeLeft%, %ClickShakeTop%, %ClickShakeRight%, %ClickShakeBottom%, 0xFFFFFF, %ClickShakeColorTolerance%, Fast
			if (!ErrorLevel && Abs(ClickX2 - ClickX) <= 15 && Abs(ClickY2 - ClickY) <= 15)
				{
				_seen++
				ClickX := ClickX2
				ClickY := ClickY2
				}
			}
		if (_seen < 2)
			goto ClickShakeModeRedo
		; aim a little into the text, away from the very first pixel
		ClickX := ClickX + 8
		ClickY := ClickY + 6
		HudSet(9, "Click X: " . ClickX)
		HudSet(10, "Click Y: " . ClickY)
		; V13: the old check needed BOTH x and y to differ, so a button at the same x or y was skipped and the
		; macro got stuck. Now: click if it moved a little, OR if the same spot is still there after 700 ms.
		if (Abs(ClickX - MemoryX) > 12 or Abs(ClickY - MemoryY) > 12 or (A_TickCount - LastClickTick) > 700)
			{
			ClickCount++
			click, %ClickX%, %ClickY%
			LastClickTick := A_TickCount
			HudSet(11, "Click Count: " . ClickCount)
			MemoryX := ClickX
			MemoryY := ClickY
			}
		goto ClickShakeModeRedo
		}
	else
		{
		goto ClickShakeModeRedo
		}
	}

;====================================================================================================;

; Navigation shake mode removed

;=========== BAR ====================================================================================================;
BarMinigame:
sleep %BaitDelay%
if (Sera == true)
	{
		HudSet(7, "Current Task: Stablizing Seraphic")
		HudSet(8, "")
		loop, 25
		{
			send {lbutton down}
			sleep 50
			send {lbutton up}
			sleep 30
		}
		send {lbutton down}
		sleep 800
		send {lbutton up}
	}
; Thanks Lunar ==================
; V13: had a stray colon ("if Control == 0:") so this guard never ran
if (Control == 0)
	Control := 0.001
WhiteBarSize := Round((A_ScreenWidth / 247.03) * (InStr(Control, "0.") ? (Control * 100) : Control) + (A_ScreenWidth / 8.2759), 0)
sleep 50
goto BarMinigameSingle


;====================================================================================================;

BarMinigameSingle:

	EndMinigame := false
	FishMiss := 0
	FishMissTick := 0
	EndConfirmMs := 600
	HudSet(7, "Current Task: Playing Bar Minigame")
	HudSet(8, "Bar Size: " . WhiteBarSize)
	HudSet(10, "Looking for Bar")
	HalfBarSize := WhiteBarSize/2
	Deadzone := WhiteBarSize*0.1
	Deadzone2 := HalfBarSize*0.75
	
	MaxLeftBar := FishBarLeft+(WhiteBarSize*SideBarRatio)
	MaxRightBar := FishBarRight-(WhiteBarSize*SideBarRatio)
	settimer, BarMinigame2, %ScanDelay%
	
BarMinigameAction:
if (EndMinigame == true)
	{
		MinigameCount++
		if (AutoFeed == true)
			gosub, TryFeed
		else
			sleep %RestartDelay%
		goto RestartMacro
	}
while (Paused)
	{
	send {lbutton up}
	sleep 100
	}
if (Action == 0)
	{
		SideToggle := false
		send {lbutton down}
		sleep 10
		send {lbutton up}
		sleep 10
	}
else if (Action == 1)
	{
		SideToggle := false
		send {lbutton up}
		if (AnkleBreak == false)
		{
			sleep %AnkleBreakDuration%
			AnkleBreakDuration := 0
		}
		AdaptiveDuration := 0.5 + 0.5 * (DistanceFactor ** 1.2)
		if (DistanceFactor < 0.2)
			AdaptiveDuration := 0.15 + 0.15 * DistanceFactor
		Duration := Abs(Direction) * StableLeftMultiplier * PixelScaling * AdaptiveDuration
		sleep %Duration%
		send {lbutton down}
		CounterStrafe := Duration/StableLeftDivision
		sleep %CounterStrafe%
		AnkleBreak := true
		AnkleBreakDuration := AnkleBreakDuration+(Duration-CounterStrafe)*LeftAnkleBreakMultiplier
	}
else if (Action == 2)
	{
		SideToggle := false
		send {lbutton down}
		if (AnkleBreak == true)
		{
			sleep %AnkleBreakDuration%
			AnkleBreakDuration := 0
		}
		AdaptiveDuration := 0.5 + 0.5 * (DistanceFactor ** 1.2)
		if (DistanceFactor < 0.2)
			AdaptiveDuration := 0.15 + 0.15 * DistanceFactor
		Duration := Abs(Direction) * StableRightMultiplier * PixelScaling * AdaptiveDuration
		sleep %Duration%
		send {lbutton up}
		CounterStrafe := Duration/StableRightDivision
		sleep %CounterStrafe%
		AnkleBreak := false
		AnkleBreakDuration := AnkleBreakDuration+(Duration-CounterStrafe)*RightAnkleBreakMultiplier
	}
else if (Action == 3)
	{
		if (SideToggle == false)
		{
			AnkleBreak := "none"
			AnkleBreakDuration := 0
			SideToggle := true
			send {lbutton up}
			sleep %SideDelay%
		}
		sleep %ScanDelay%
	}
else if (Action == 4)
	{
		if (SideToggle == false)
		{
			AnkleBreak := "none"
			AnkleBreakDuration := 0
			SideToggle := true
			send {lbutton down}
			sleep %SideDelay%
		}
		sleep %ScanDelay%
	}
else if (Action == 5)
	{
		SideToggle := false
		send {lbutton up}
		if (AnkleBreak == false)
		{
			sleep %AnkleBreakDuration%
			AnkleBreakDuration := 0
		}
		MinDuration := 10
		if (Control == 0.15 or Control > 0.15){
			MaxDuration := WhiteBarSize*0.88
		}else if(Control == 0.2 or Control > 0.2){
			MaxDuration := WhiteBarSize*0.8
		}else if(Control == 0.25 or Control > 0.25){
			MaxDuration := WhiteBarSize*0.75
		}else{
			MaxDuration := WhiteBarSize + (Abs(Direction) * 0.2)
		}
		Duration := Max(MinDuration, Min(Abs(Direction) * UnstableLeftMultiplier * PixelScaling, MaxDuration))
		sleep %Duration%
		send {lbutton down}
		CounterStrafe := Duration/UnstableLeftDivision
		sleep %CounterStrafe%
		AnkleBreak := true
		AnkleBreakDuration := AnkleBreakDuration+(Duration-CounterStrafe)*LeftAnkleBreakMultiplier
	}
else if (Action == 6)
	{
		SideToggle := false
		send {lbutton down}
		if (AnkleBreak == true)
		{
			sleep %AnkleBreakDuration%
			AnkleBreakDuration := 0
		}
		MinDuration := 10
		if (Control == 0.15 or Control > 0.15){
			MaxDuration := WhiteBarSize*0.88
		}else if(Control == 0.2 or Control > 0.2){
			MaxDuration := WhiteBarSize*0.8
		}else if(Control == 0.25 or Control > 0.25){
			MaxDuration := WhiteBarSize*0.75
		}else{
			MaxDuration := WhiteBarSize + (Abs(Direction) * 0.2)
		}	
		Duration := Max(MinDuration, Min(Abs(Direction) * UnstableRightMultiplier * PixelScaling, MaxDuration))
		sleep %Duration%
		send {lbutton up}
		CounterStrafe := Duration/UnstableRightDivision
		sleep %CounterStrafe%
		AnkleBreak := false
		AnkleBreakDuration := AnkleBreakDuration+(Duration-CounterStrafe)*RightAnkleBreakMultiplier
	}
else
	{
		sleep %ScanDelay%
	}
goto BarMinigameAction



BarMinigame2:
if (Paused)
	return
sleep 1
PixelSearch, FishX, , SearchLeft, FishBarTop, SearchRight, FishBarBottom, %FishColorBGR%, %FishBarColorTolerance%, Fast
if !ErrorLevel
	{
	FishMiss := 0
	FishMissTick := 0
	FishX := FishX + FishOffset
	tooltip, +, %FishX%, %FishBarTooltipHeight%, 20
	if (FishX < MaxLeftBar)
		{
			Action := 3
			tooltip, |, %MaxLeftBar%, %FishBarTooltipHeight%, 19
			HudSet(10, "Direction: Max Left")
			gosub, GetArrowX
			if (ArrowOK)
				{
					tooltip, <-, %ArrowX%, %FishBarTooltipHeight%, 18
					if (MaxLeftBar < ArrowX)
					{
						SideToggle := false
					}
				}
			return
		}
	else if (FishX > MaxRightBar)
		{
			Action := 4
			tooltip, |, %MaxRightBar%, %FishBarTooltipHeight%, 19
			HudSet(10, "Direction: Max Right")
			gosub, GetArrowX
			if (ArrowOK)
				{
					tooltip, ->, %ArrowX%, %FishBarTooltipHeight%, 18
					if (MaxRightBar > ArrowX)
					{
						SideToggle := false
					}
				}
			return
		}
	gosub, MeasureBar
	if (BarOK)
		{
			tooltip, , , , 18
			BarX := BarCX
			Direction := BarX - FishX
			DistanceFactor := Abs(Direction) / HalfBarSize

			Ratio2 := Deadzone2/WhiteBarSize
			if (Direction > Deadzone && Direction < Deadzone2)
			{
				Action := 1
				HudSet(10, "Tracking direction: <")
				tooltip, <, %BarX%, %FishBarTooltipHeight%, 19
			}
			else if (Direction < -Deadzone && Direction > -Deadzone2)
			{
				Action := 2
				HudSet(10, "Tracking direction: >")
				tooltip, >, %BarX%, %FishBarTooltipHeight%, 19
			}
			else if (Direction > Deadzone2)
			{
				Action := 5
				HudSet(10, "Tracking direction: <<<")
				tooltip, <, %BarX%, %FishBarTooltipHeight%, 19
			}
			else if (Direction < -Deadzone2)
			{
				Action := 6
				HudSet(10, "Tracking direction: >>>")
				tooltip, >, %BarX%, %FishBarTooltipHeight%, 19
			}
			else
			{
				Action := 0
				HudSet(10, "Stabilizing")
				tooltip, ., %BarX%, %FishBarTooltipHeight%, 19
			}
		}
	else
		{
			Direction := HalfBarSize
			gosub, GetArrowX
			ArrowX := ArrowX-FishX
			if (ArrowX > 0)
			{
				Action := 5
				BarX := FishX+HalfBarSize
				HudSet(10, "Tracking direction: <<<")
				tooltip, <, %BarX%, %FishBarTooltipHeight%, 19
			}
			else
			{
				Action := 6
				BarX := FishX-HalfBarSize
				HudSet(10, "Tracking direction: >>>")
				tooltip, >, %BarX%, %FishBarTooltipHeight%, 19
			}
		}
	}
else
	{
		; V13: the fish must be missing for FishLostFrames scans in a row before the minigame counts as over
		; V13: only count the catch as finished when the fish has been gone for EndConfirmMs
		; AND the bar is gone too. If the bar is still on screen the fish is just hidden for a moment.
		FishMiss++
		if (FishMissTick = 0)
			FishMissTick := A_TickCount
		; The Feed button only appears after a catch, so seeing it means the minigame is definitely over
		_feedNow := false
		if (AutoFeed == true)
			{
			PixelSearch, , , %FeedLeft%, %FeedTop%, %FeedRight%, %FeedBottom%, 0x4580FF, 10, Fast
			if !ErrorLevel
				_feedNow := true
			}
		if (!_feedNow)
			{
			gosub, MeasureBar
			if (BarOK && (A_TickCount - FishMissTick) < 1500)
				return
			if (FishMiss < FishLostFrames || (A_TickCount - FishMissTick) < EndConfirmMs)
				return
			}
		FishMiss := 0
		FishMissTick := 0
		HudSet(10, "")
		HudSet(11, "")
		HudSet(12, "")
		HudSet(14, "")
		HudSet(15, "")
		tooltip, , , , 17
		tooltip, , , , 18
		tooltip, , , , 19
		tooltip, , , , 20
		EndMinigame := true
		settimer, BarMinigame2, Off
	}

return

; V13: finds the player bar. Sets BarOK and BarCX (the bar's center).
; With a Bar Right-Edge Color it measures both edges and uses their exact midpoint.
; Without one it uses the left edge plus half the bar size, exactly like V12.
; V13: Hammy Shork rod - clicks the orange-outlined "Feed" button if it shows up after a catch.
; Only runs when Auto Feed is ticked, so your fish are kept when it is off.
TryFeed:
	_dur := (RestartDelay > 2000) ? RestartDelay : 2000
	_t := A_TickCount
	_fed := false
	while (A_TickCount - _t < _dur && !_fed)
	{
		if (!_fed)
		{
			PixelSearch, FdX, FdY, %FeedLeft%, %FeedTop%, %FeedRight%, %FeedBottom%, 0x4580FF, 10, Fast
			if (!ErrorLevel)
			{
				; Let go of the mouse first: the minigame can leave the left button held down, which makes a click do nothing
				send {lbutton up}
				sleep 40
				_fx := FdX + 22
				_fy := FdY + 14
				Loop, 2
					{
					; move in two steps so Roblox sees a real mouse move, then use the same click the shake uses
					MouseMove, % _fx - 6, % _fy - 4
					sleep 60
					MouseMove, %_fx%, %_fy%
					sleep 80
					click, %_fx%, %_fy%
					HudSet(10, "Fed the rod (click " . A_Index . ")")
					sleep 450
					PixelSearch, , , %FeedLeft%, %FeedTop%, %FeedRight%, %FeedBottom%, 0x4580FF, 10, Fast
					if ErrorLevel
						break
					}
				_fed := true
			}
		}
		sleep 60
	}
return

MeasureBar:
	BarOK := false
	PixelSearch, BarLX, , SearchLeft, FishBarTop, SearchRight, FishBarBottom, %BarColorBGR%, %WhiteBarColorTolerance%, Fast
	if ErrorLevel
		return
	BarCX := BarLX + HalfBarSize
	BarOK := true
	if (BarRightColorBGR != "")
		{
		; X1 is larger than X2 on purpose: this searches right-to-left, so the first row's rightmost match is the right edge
		PixelSearch, BarRX, , SearchRight, FishBarTop, SearchLeft, FishBarBottom, %BarRightColorBGR%, %WhiteBarColorTolerance%, Fast
		if (!ErrorLevel && BarRX > BarLX + 50)
			{
			BarCX := (BarLX + BarRX) / 2
			; V13: if the fish has the same dark outline color as the bar (Hammy Shork), a fish outside the bar
			; can be mistaken for a bar edge. A measured width much larger than the bar means that happened,
			; so trust the edge that is NOT next to the fish.
			if ((BarRX - BarLX) > WhiteBarSize * 1.2)
				{
				if (Abs(FishX - BarLX) <= 14)
					BarCX := BarRX - HalfBarSize
				else if (Abs(FishX - BarRX) <= 14)
					BarCX := BarLX + HalfBarSize
				}
			}
		}
return

; V13: finds the "arrow" (a marker for where the bar is). Sets ArrowOK and ArrowX.
GetArrowX:
	ArrowOK := false
	if (BarRightColorBGR != "")
		{
		gosub, MeasureBar
		if (BarOK)
			{
			ArrowX := BarCX
			ArrowOK := true
			return
			}
		}
	PixelSearch, ArrowX, , SearchLeft, FishBarTop, SearchRight, FishBarBottom, %ArrowColorBGR%, %ArrowColorTolerance%, Fast
	if !ErrorLevel
		ArrowOK := true
return

;====================================================================================================;
; V13: GUI helper functions (kept at the end of the file)

AddTitle(page, text) {
	global
	Gui, Font, s16 Bold cFFFFFF, %FontName%
	Gui, Add, Text, x100 y20 w540 h34, %text%
	Gui, Font, s9 Norm cECE9F5, %FontName%
}

AddHeader(page, x, y, text) {
	global
	Gui, Font, s8 Bold c%ACCENT%, %FontName%
	Gui, Add, Text, x%x% y%y%, %text%
	Gui, Font, s9 Norm cECE9F5, %FontName%
}

AddHint(page, x, y, text, w := 300) {
	global
	Gui, Font, s9 Norm c8E88A3, %FontName%
	Gui, Add, Text, x%x% y%y% w%w%, %text%
	Gui, Font, s9 Norm cECE9F5, %FontName%
}

AddWarn(page, x, y, text) {
	global
	Gui, Font, s9 Bold cFFB454, %FontName%
	Gui, Add, Text, x%x% y%y%, %text%
	Gui, Font, s9 Norm cECE9F5, %FontName%
}

AddLabel(page, x, y, text) {
	global
	Gui, Add, Text, x%x% y%y%, %text%
}

AddCheck(page, x, y, label, var, extra := "") {
	global
	Gui, Add, Checkbox, x%x% y%y% v%var% %extra% -Theme, %label%
}

AddField(page, x, y, label, var, default, w := 80, labelWidth := 230) {
	global
	AddLabel(page, x, y + 7, label)
	_px := x + labelWidth
	_fx := _px + 1
	_fy := y + 1
	_fw := w - 2
	_ex := _px + 10
	_ey := y + 5
	_ew := w - 20
	Gui, Add, Text, x%_px% y%y% w%w% h30 Background%OUTLINE% v%var%_o
	Gui, Add, Text, x%_fx% y%_fy% w%_fw% h28 Background1B1727 v%var%_f
	Gui, Add, Edit, x%_ex% y%_ey% w%_ew% h20 v%var% -E0x200, %default%
	RoundCtrl(var . "_o", w, 30, 30)
	RoundCtrl(var . "_f", _fw, 28, 28)
	GuiControlGet, _eh, Hwnd, %var%
	SendMessage, 0xD3, 3, 131074, , ahk_id %_eh%
}

AddCombo(page, x, y, label, var, items, w := 100, labelWidth := 170) {
	global
	AddLabel(page, x, y + 3, label)
	_ex := x + labelWidth
	Gui, Add, ComboBox, x%_ex% y%y% w%w% v%var%, %items%
}

AddLink(page, x, y, label, gl) {
	global
	Gui, Font, s9 Underline c%ACCENT%, %FontName%
	Gui, Add, Text, x%x% y%y% g%gl%, %label%
	Gui, Font, s9 Norm cECE9F5, %FontName%
}

; Clickable "button" made from a Text control (real buttons can't be themed dark)
AddButton(x, y, w, h, label, gl, bg, fg, ol := "") {
	global
	if (ol != "")
	{
		_ox := x - 1
		_oy := y - 1
		_ow := w + 2
		_oh := h + 2
		Gui, Add, Text, x%_ox% y%_oy% w%_ow% h%_oh% Background%ol% vBtnO_%gl%
		RoundCtrl("BtnO_" . gl, _ow, _oh, _oh)
	}
	Gui, Font, s9 Bold c%fg%, %FontName%
	Gui, Add, Text, x%x% y%y% w%w% h%h% +0x200 Center Background%bg% vBtn_%gl% g%gl%, %label%
	RoundCtrl("Btn_" . gl, w, h, h)
	Gui, Font, s9 Norm cECE9F5, %FontName%
}

; Switches the (hidden) tab control, then restyles the sidebar to match
ShowPage(n) {
	global
	local q
	GuiControl, 1:Choose, PageTab, %n%
	Loop, 6
	{
		q := A_Index
		if (q = n)
			Gui, 4:Font, s10 Bold c%ACCENT%, %FontName%
		else
			Gui, 4:Font, s10 Norm cA39FB5, %FontName%
		GuiControl, 4:Font, Nav%q%
		if (q = n)
			Gui, 1:Font, s12 Bold c%ACCENT%, %FontName%
		else
			Gui, 1:Font, s12 Norm cA39FB5, %FontName%
		GuiControl, 1:Font, Rail%q%
	}
	Gui, 4:Font, s9 Norm cECE9F5, %FontName%
	Gui, 1:Font, s9 Norm cECE9F5, %FontName%
	GuiControl, 4:Move, NavPill, % "y" . (110 + (n - 1) * 44)
	GuiControl, 1:Move, RailPill, % "y" . (118 + (n - 1) * 44)
}

; Rounds the corners of a control (uses the control's variable name)
RoundCtrl(var, w, h, r := 8) {
	global
	GuiControlGet, _rh, Hwnd, %var%
	WinSet, Region, 0-0 W%w% H%h% R%r%-%r%, ahk_id %_rh%
}

; Lets you drag the frameless window by clicking an empty area or a label
DragWindow(wParam, lParam, msg, hwnd) {
	global
	; Only drag the main window, and only from empty background (never from a button or field),
	; so clicks on the floating Start/Pause/Stop bar are never swallowed.
	if (hwnd = MainHwnd && A_GuiControl = "")
		PostMessage, 0xA1, 2, , , ahk_id %MainHwnd%
}

; Small always-on-top bar with Start / Pause / Stop. It never takes focus, so Roblox stays the active window.
ShowControlPanel() {
	global
	Gui, 2:Default
	Gui, +AlwaysOnTop -Caption +ToolWindow +E0x08000000 +HwndPanelHwnd
	Gui, Color, 0D0B14, 1B1727
	Gui, Margin, 0, 0
	Gui, Font, s9 cECE9F5, %FontName%
	AddButton(12, 11, 100, 34, "Start  (P)", "PanelStart", "8B5CF6", "FFFFFF", ACCENT)
	AddButton(120, 11, 100, 34, "Pause  (N)", "PanelPause", "1B1727", "ECE9F5", OUTLINE)
	AddButton(228, 11, 100, 34, "Stop  (O)", "PanelStop", "1B1727", "ECE9F5", OUTLINE)
	_px := Round((A_ScreenWidth - 340) / 2)
	Gui, Show, x%_px% y12 w340 h56 NoActivate, FischPanel
	WinSet, Region, 0-0 W340 H56 R56-56, ahk_id %PanelHwnd%
	Gui, 1:Default
}

; ===== V13: rounded black HUD with purple text (replaces the old yellow tooltips on the left) =====
; HudSet(line, text) sets one of the 16 lines. Empty text hides the line; the pill resizes to fit.
CreateHud() {
	global
	if (HudReady)
		return
	HudW := 340
	Gui, 3:Default
	Gui, +AlwaysOnTop -Caption +ToolWindow +E0x80020 +E0x08000000 +HwndHudHwnd
	Gui, Color, 3B2F63
	Gui, Margin, 0, 0
	_iw := HudW - 2
	Gui, Add, Text, x1 y1 w%_iw% h40 Background0D0B14 vHudBG HwndHudBGHwnd
	_tw := HudW - 44
	Loop, 16
	{
		if (A_Index = 1)
			Gui, Font, s8 Norm c8E88A3, %FontName%
		else if (A_Index = 2)
			Gui, Font, s9 Bold c%ACCENT%, %FontName%
		else if (A_Index = 3)
			Gui, Font, s9 Norm cC4B5FD, %FontName%
		Gui, Add, Text, x22 y14 w%_tw% h20 Background0D0B14 Hidden vHudL%A_Index%,
	}
	_hx := WindowLeft + 14
	_hy := WindowTop + Tooltip1 - 18
	Gui, Show, x%_hx% y%_hy% w%HudW% h60 NoActivate, FischHud
	WinSet, Transparent, 238, ahk_id %HudHwnd%
	HudReady := true
	HudSig := ""
	Gui, 1:Default
	HudSet(1, HudText1)
}

HudSet(n, text) {
	global
	local i, t, sig, y, hh, ww, iw, ih, r
	HudText%n% := text
	if (!HudReady)
		return
	Critical
	sig := ""
	Loop, 16
	{
		i := A_Index
		t := HudText%i%
		sig .= (t != "") ? "1" : "0"
		if (t != HudShown%i%)
		{
			HudShown%i% := t
			GuiControl, 3:, HudL%i%, %t%
		}
	}
	if (sig != HudSig)
	{
		HudSig := sig
		y := 14
		Loop, 16
		{
			i := A_Index
			if (HudText%i% != "")
			{
				GuiControl, 3:MoveDraw, HudL%i%, y%y%
				GuiControl, 3:Show, HudL%i%
				y += 22
			}
			else
				GuiControl, 3:Hide, HudL%i%
		}
		ww := HudW
		hh := y + 10
		iw := ww - 2
		ih := hh - 2
		GuiControl, 3:Move, HudBG, w%iw% h%ih%
		WinMove, ahk_id %HudHwnd%, , , , %ww%, %hh%
		r := (hh < 56) ? hh : 56
		WinSet, Region, 0-0 W%ww% H%hh% R%r%-%r%, ahk_id %HudHwnd%
		r := (ih < 54) ? ih : 54
		WinSet, Region, 0-0 W%iw% H%ih% R%r%-%r%, ahk_id %HudBGHwnd%
	}
	Critical, Off
}

; Turns an RGB hex color ("8F7B59", "#8F7B59" or "0x8F7B59") into the BGR form PixelSearch expects. Returns "" if it isn't 6 hex digits.
RGBtoBGR(c) {
	c := RegExReplace(Trim(c), "i)^(0x|#)")
	if !RegExMatch(c, "i)^[0-9A-F]{6}$")
		return ""
	return "0x" . SubStr(c, 5, 2) . SubStr(c, 3, 2) . SubStr(c, 1, 2)
}

; Writes a built-in config file the first time only
MakeBuiltin(name, v) {
	f := A_ScriptDir . "\" . name . ".ini"
	if FileExist(f)
		return
	k := "Control|FishBarColorTolerance|WhiteBarColorTolerance|ArrowColorTolerance|FishColor|BarColor|BarRightColor|ArrowColor|FishOffset|BarPad|FishLostFrames|AutoFeed"
	a := StrSplit(k, "|")
	b := StrSplit(v, "|")
	for i, key in a
	{
		val := b[i]
		sect := (key = "AutoFeed") ? "General" : "Minigame"
		IniWrite, %val%, %f%, %sect%, %key%
	}
}

; One row of the Colors block: label, hex color, tolerance, Pick, Default
AddColorRow(page, y, label, colVar, colDef, tolVar, tolDef, pickGl, defGl) {
	global
	AddLabel(page, 100, y + 7, label)
	; round color square (a Progress bar so its color can be changed live)
	_sy := y + 3
	Gui, Add, Progress, x226 y%_sy% w24 h24 c1B1727 Background1B1727 -Theme vSw%colVar%, 100
	RoundCtrl("Sw" . colVar, 24, 24, 8)
	AddPillEdit(254, y, 78, colVar, colDef)
	if (tolVar != "")
		AddPillEdit(338, y, 44, tolVar, tolDef)
	else
		AddHint(page, 338, y + 8, "= left", 40)
	AddLink(page, 390, y + 7, "Pick", pickGl)
	AddLink(page, 422, y + 7, "Reset", defGl)
}

; A rounded, outlined text box with no label (same look as AddField's boxes)
AddPillEdit(x, y, w, var, default) {
	global
	_fx := x + 1
	_fy := y + 1
	_fw := w - 2
	_ex := x + 10
	_ey := y + 5
	_ew := w - 20
	Gui, Add, Text, x%x% y%y% w%w% h30 Background%OUTLINE% v%var%_o
	Gui, Add, Text, x%_fx% y%_fy% w%_fw% h28 Background1B1727 v%var%_f
	Gui, Add, Edit, x%_ex% y%_ey% w%_ew% h20 v%var% -E0x200, %default%
	RoundCtrl(var . "_o", w, 30, 30)
	RoundCtrl(var . "_f", _fw, 28, 28)
	GuiControlGet, _eh, Hwnd, %var%
	SendMessage, 0xD3, 3, 131074, , ahk_id %_eh%
}

; Rod presets: Control | fish tol | bar tol | arrow tol | fish | bar left | bar right | arrow | offset | pad | lost frames | auto feed
; KEEP = leave that box as it is
ApplyRod(n) {
	global
	Gui, 1:Default
	if (n = "Astrea Serenade")
		v := "0.3|10|8|25|8F7B59|D8C55B|9E59FF|E9D7FE|4|10|5|0"
	else if (n = "Hammy Shork")
		v := "0.15|5|8|8|434B5B|464646|464646|464646|0|10|3|1"
	else if (n = "Standard (white bar)")
		v := "KEEP|5|15|6|434B5B|FFFFFF||848587|0|0|1|KEEP"
	else
		return
	b := StrSplit(v, "|")
	if (b[1] != "KEEP")
		GuiControl,, Control, % b[1]
	GuiControl,, FishBarColorTolerance, % b[2]
	GuiControl,, WhiteBarColorTolerance, % b[3]
	GuiControl,, ArrowColorTolerance, % b[4]
	GuiControl,, FishColor, % b[5]
	GuiControl,, BarColor, % b[6]
	GuiControl,, BarRightColor, % b[7]
	GuiControl,, ArrowColor, % b[8]
	GuiControl,, FishOffset, % b[9]
	GuiControl,, BarPad, % b[10]
	GuiControl,, FishLostFrames, % b[11]
	if (b[12] != "KEEP")
		GuiControl,, AutoFeed, % b[12]
}

; Approximate text color of each mutation name (taken from the in-game list). Returns its color, a safe
; tolerance (half the gap to the most similar mutation, so similar colors are not mixed up), and that neighbor.
MutInfo(n) {
	global MI_tol, MI_twin, MI_dist
	t := "Albino=D9DBDC|Darkened=484848|Negative=6358B6|Glossy=83C7E1|Bioluminescent=64B2BD|Lunar=A090D6|Translucent=78DCA7|Electric=E2D95C|Hexed=830B0C|Silver=B3CEDC|Entrenched=2F3761|Scorched=3E2119|Boreal=312C29|Frozen=77E2CD|Mosaic=DDABE1|Amber=D46532|Abyssal=1417A2|Coral=B983D4|Decayed=EFEFEF|Gusty=ADCADE|Poisoned=554075|Fossilized=B19BD9|Vined=66A969|Crimson=732425|Honey=D79A32|Midas=D78542|Petrified=77746F|Fallen=53524B|Greedy=DBA827|Spirit=524679|Mourned=0A1427|Mythical=BC4574|Shrouded=313A33"
	MI_tol := 25
	MI_twin := ""
	MI_dist := 99
	mine := ""
	cnt := 0
	Loop, Parse, t, |
	{
		cnt++
		p := InStr(A_LoopField, "=")
		nm%cnt% := SubStr(A_LoopField, 1, p - 1)
		hx%cnt% := SubStr(A_LoopField, p + 1)
		if (nm%cnt% = n)
			mine := hx%cnt%
	}
	if (mine = "")
		return ""
	mr := ("0x" . SubStr(mine, 1, 2)) + 0
	mg := ("0x" . SubStr(mine, 3, 2)) + 0
	mb := ("0x" . SubStr(mine, 5, 2)) + 0
	best := 999
	k := 1
	while (k <= cnt)
	{
		if (nm%k% != n)
		{
			dr := Abs((("0x" . SubStr(hx%k%, 1, 2)) + 0) - mr)
			dg := Abs((("0x" . SubStr(hx%k%, 3, 2)) + 0) - mg)
			db := Abs((("0x" . SubStr(hx%k%, 5, 2)) + 0) - mb)
			d := dr
			if (dg > d)
				d := dg
			if (db > d)
				d := db
			if (d < best)
			{
				best := d
				MI_twin := nm%k%
			}
		}
		k++
	}
	MI_dist := best
	tl := best // 2 - 1
	if (tl > 25)
		tl := 25
	if (tl < 2)
		tl := 2
	MI_tol := tl
	return mine
}

; Waits for the totem. During Auto Appraisal the stop keys work here too (returns true when stopped).
TotemWait(ms) {
	global ApprRunning
	if (ApprRunning)
		return StopSleep(ms)
	Sleep %ms%
	return false
}

; Stop keys for Auto Appraisal / Pick: O or End. The hotkeys near the other hotkeys also set ApprStop in the middle of a wait.
StopPressed() {
	global ApprStop
	return (ApprStop || GetKeyState("o", "P") || GetKeyState("End", "P"))
}

; Waits ms milliseconds in 20 ms steps. Returns true as soon as a stop key is pressed.
StopSleep(ms) {
	t := A_TickCount
	while (A_TickCount - t < ms)
	{
		if (StopPressed())
			return true
		Sleep 20
	}
	return StopPressed()
}

; True when a hex color (RRGGBB) is near-black, like Mourned's text
IsDarkHex(h) {
	if (!RegExMatch(h, "^[0-9A-Fa-f]{6}$"))
		return false
	r := ("0x" . SubStr(h, 1, 2)) + 0
	g := ("0x" . SubStr(h, 3, 2)) + 0
	b := ("0x" . SubStr(h, 5, 2)) + 0
	return (r <= 60 && g <= 60 && b <= 60)
}

; Counts near-black pixels in the 4x4 block that starts at (cx, cy). Thick black letters give 14+ of 16, thin outlines far fewer.
SolidBlock(cx, cy) {
	n := 0
	yy := cy
	while (yy < cy + 4)
	{
		xx := cx
		while (xx < cx + 4)
		{
			PixelGetColor, c, %xx%, %yy%, RGB
			if (((c >> 16) & 255) <= 55 && ((c >> 8) & 255) <= 55 && (c & 255) <= 55)
				n++
			xx++
		}
		yy++
	}
	return n
}

; Counts thick dark blobs (4x4 blocks, about 4 pixels apart) in a screen area, stopping at "need". bgr is the color in
; PixelSearch format. Sets ox/oy to the first blob. Thin dark outlines on other text give almost none; thick black letters give many.
FindSolid(x1, y1, x2, y2, bgr, tol, need, ByRef ox, ByRef oy) {
	ox := 0
	oy := 0
	if (x1 > x2 || y1 > y2)
		return 0
	cx := x1
	cy := y1
	rowMode := false
	found := 0
	iter := 0
	while (iter < 400)
	{
		iter++
		if (StopPressed())
			return found
		if (rowMode)
			PixelSearch, fx, fy, %cx%, %cy%, %x2%, %cy%, %bgr%, %tol%, Fast
		else
			PixelSearch, fx, fy, %x1%, %cy%, %x2%, %y2%, %bgr%, %tol%, Fast
		if ErrorLevel
		{
			if (!rowMode)
				return found
			rowMode := false
			cy++
			if (cy > y2)
				return found
			continue
		}
		if (SolidBlock(fx, fy) >= 14)
		{
			if (found = 0)
			{
				ox := fx
				oy := fy
			}
			found++
			if (found >= need)
				return found
		}
		rowMode := true
		cx := fx + 4
		cy := fy
		if (cx > x2)
		{
			rowMode := false
			cy := fy + 1
			if (cy > y2)
				return found
		}
	}
	return found
}

; Counts the pixels within r of (cx, cy) whose color is within tol of rgb (a number like 0xB19BD9)
ColorHits(cx, cy, rgb, tol, r) {
	tr := (rgb >> 16) & 255
	tg := (rgb >> 8) & 255
	tb := rgb & 255
	n := 0
	yy := cy - r
	while (yy <= cy + r)
	{
		xx := cx - r
		while (xx <= cx + r)
		{
			PixelGetColor, c, %xx%, %yy%, RGB
			if (Abs(((c >> 16) & 255) - tr) <= tol && Abs(((c >> 8) & 255) - tg) <= tol && Abs((c & 255) - tb) <= tol)
				n++
			xx++
		}
		yy++
	}
	return n
}

; Purple frame on screen (click-through) around a rectangle, drawn in GUI window n
DrawFrame(n, x1, y1, x2, y2) {
	global ACCENT
	w := x2 - x1
	h := y2 - y1
	if (w < 6 || h < 6)
		return
	w2 := w - 2
	h2 := h - 2
	Gui, %n%:Destroy
	Gui, %n%:+AlwaysOnTop -Caption +ToolWindow +E0x80020 +E0x08000000 +HwndFrH
	Gui, %n%:Color, 010101
	Gui, %n%:Add, Text, x0 y0 w%w% h2 Background%ACCENT%
	Gui, %n%:Add, Text, x0 y%h2% w%w% h2 Background%ACCENT%
	Gui, %n%:Add, Text, x0 y0 w2 h%h% Background%ACCENT%
	Gui, %n%:Add, Text, x%w2% y0 w2 h%h% Background%ACCENT%
	Gui, %n%:Show, x%x1% y%y1% w%w% h%h% NoActivate
	WinSet, TransColor, 010101, ahk_id %FrH%
}
