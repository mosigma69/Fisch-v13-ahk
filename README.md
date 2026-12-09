# Fisch-v13-ahk# Fisch Macro V13

A fan-made edit of an AutoHotkey macro for the Roblox game **Fisch**. It watches your screen and sends mouse and keyboard input, the same way you would, to cast, shake, play the catch minigame and restart.

> **Based on the macro by AsphaltCake. Edited by jojohamed.**
> This is an unofficial fan project. It is not made by or connected to Roblox or the Fisch developers.

---

## Please read this first

**You do not have to use this. If anything about it makes you uneasy, just walk away. That is completely fine, and no one will mind.**

Here is how you can check it for yourself instead of taking my word for it:

- **It is one plain-text file** (`FischV13.ahk`). Right-click it, choose *Open with → Notepad*, and read it. Nothing is hidden or compiled.
- **It does not read or change the game's memory or files.** It only takes screenshots of your screen (to find colors) and sends mouse and keyboard input.
- **It has no code that downloads anything, uploads anything or talks to a server.** Search the file for `UrlDownload`, `WinHttp`, `XMLHTTP` or `powershell`. You will find none.
- The only places it opens anything outside the macro are the **link buttons** in the window, which open a web page in your browser when you click them.
- It saves your settings in a `.ini` text file next to the script. Nothing else is written.
- Only download it from this page. Do not run copies from anywhere else, and I will never ask you to run a `.exe`.

If you are unsure, run it only on a computer you are comfortable with, or inside a virtual machine, or ask someone you trust to read the file first.

### Risk to your Roblox account

**Using macros may break Roblox's or the game's rules, and accounts can be actioned.** The macro does not touch the game's memory, so it is unlikely to be detected by anti-cheat, but I can't promise anything. **Use it at your own risk.** Check the rules yourself before you use it.

---

## What it does

- **Auto fishing:** casts, shakes, plays the minigame and restarts.
- **Rod presets:** Astrea Serenade, Hammy Shork and a Standard (white bar) preset. Everything can be changed on the Minigame page.
- **Auto Feed** for the Hammy Shork rod, and an optional **Seraphic Rod** check.
- **Auto Totem while fishing:** put the totem you want in a hotbar slot, type the slot number, and it uses it every number of catches you choose.
- **Auto Appraisal (Tools page):** keeps appraising until your item gets the mutation you picked. It checks the color of the result line, and it stops the second it sees it. It can also use a totem every X tries.
- **Color pickers and a test button** so you can set colors from your own screen.
- Save and load your settings as configs.

---

## Setup

1. **You must install AutoHotkey v1.1 first.** Go to the official site, <https://www.autohotkey.com>, and open the **Download** page.
   - The big main button there is for **v2**. **Do not use that one. This macro will not run on v2.**
   - You need the older version, **v1.1**. It is the one the site marks as the old / "deprecated" version, so it is usually a smaller link below the main button. Look for the one that says **v1.1**.
   - Download it from autohotkey.com only, run the installer, and pick the default options.
2. Download `FischV13.ahk` and double-click it.
3. Open Roblox and join Fisch. **Do not use Roblox in full screen.** Use windowed mode.
4. Pick your rod preset, check the settings, and press **START MACRO**.

If settings will not save or load, right-click the script and choose **Run as administrator**.

## Hotkeys (while the macro is running)

| Key | What it does |
| --- | --- |
| **P** | Start |
| **N** | Pause / resume |
| **K** | Show the search area |
| **O** | Reload (stops everything) |
| **M** | Exit the macro |
| **O** or **End** | Stop Auto Appraisal or a color pick |

Esc is not used for stopping, because it opens the Roblox menu.

---

## Known limits (please be aware)

- Colors on the Tools page for mutations other than **Mourned** are best guesses. If one does not match in your game, use the **Pick** button to take the color from your own screen, then press **Test color match**.
- Results can vary with your screen resolution, graphics settings and rod. Test it for a few minutes while you watch before you leave it alone.
- Some rods need their settings adjusted on the Minigame page.
- It is a hobby project. It may have bugs. If you find one, please open an issue and describe what the bar or the macro did.

## Credits

- Original macro by **AsphaltCake**. This is an edited version of it.
- Edited and tested by **jojohamed**.

## License

No license is granted beyond personal use. Because this is based on someone else's work, please do not re-upload it as your own or sell it.
