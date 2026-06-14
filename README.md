# Wabbajack to Vortex Nexus Autoclicker

Small AutoHotkey helper for clicking Nexus Mods download buttons during Vortex modlist downloads.

The script searches the screen for button screenshots in a folder and clicks the center of the first matching image it finds. It was inspired by [parsiad/nexus-autodl](https://github.com/parsiad/nexus-autodl), but this version is a lightweight AutoHotkey script instead of a packaged app.

## Requirements

- Windows
- [AutoHotkey v1.1](https://www.autohotkey.com/download/1.1/), not AutoHotkey v2
- Recommended installer: [AutoHotkey_1.1.37.02_setup.exe](https://www.autohotkey.com/download/1.1/AutoHotkey_1.1.37.02_setup.exe)

This script uses AutoHotkey v1 command syntax such as `ImageSearch, ...` and `MouseClick, ...`. It will not run as-is under AutoHotkey v2.

## Setup

1. Install AutoHotkey v1.1.
2. Use the provided button screenshots or put your own button screenshots in the `buttons` folder instead.
3. Open `Vortex automation.ahk`.
4. If your button screenshots live somewhere else, change this line:

```ahk
ImageFolder := A_ScriptDir . "\buttons"
```

For example:

```ahk
ImageFolder := "C:\Path\To\Your\Button Screenshots"
```

The repo includes three BMP button screenshots in `buttons/` as a starting point.

## Usage

Double-click `Vortex automation.ahk` with a Nexus Mods download page visible. The script will keep scanning the screen, click matching button images, move the cursor back near the bottom-left corner, and show a small status tooltip.

To stop it, right-click the AutoHotkey tray icon and choose **Exit**.

## Tuning

If the script searches but does not find the button, try adjusting:

```ahk
ImageVariation := 20
```

Higher values tolerate more color variation, but can increase false matches.

## Troubleshooting

If downloading does not work for some reason:

- Disable uBlock or other ad blockers in the browser, as Nexus Mods does not like them.
- Make your own button screenshots. Try to include only the text inside the button, with the smallest practical amount of background.
- Avoid button borders in screenshots, because borders often prevent `ImageSearch` from finding the button reliably.
- Make sure the browser zoom level and Windows scaling match the setup used when the screenshots were captured.
- Make sure you are running the script with AutoHotkey v1.1, not v2.

## Caution

Automating downloads on Nexus Mods may violate Nexus Mods rules or terms of service. Automated downloading can be treated differently from normal manual use, and accounts may be restricted or suspended. Use this script at your own risk.

If you want a more complete app, see the original inspiration: [Nexus AutoDL](https://github.com/parsiad/nexus-autodl).

## License

MIT License. This project is based on the idea and cautionary framing of [parsiad/nexus-autodl](https://github.com/parsiad/nexus-autodl), which is also MIT licensed.
