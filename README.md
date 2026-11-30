# scrcpy USB Debug Helper

An [AutoHotkey v2](https://www.autohotkey.com/) script that enables **Developer options** and **USB debugging** on an Android phone by driving it through **scrcpy in OTG mode** with four hotkeys.

Useful when the phone's screen is broken or unreadable, and you can only send mouse and keyboard input from your PC.

![Demo](demo.gif)

*Animated illustration of the flow (not a screen recording).*

![Hotkey flow](flow.svg)

## How it works

In OTG mode, scrcpy forwards your PC mouse and keyboard to the phone over USB without needing USB debugging. This script clicks and types at fixed coordinates inside the scrcpy window to walk through the Settings menus for you.

| Key | Action |
|-----|--------|
| `F1` | Drag down from the top edge to open the notification shade |
| `F2` | Click the Settings gear |
| `F3` | Click the search bar, type `USB debugging`, press Enter |
| `F4` | Click **Build number** 7 times (0.5 s apart) to unlock Developer options |

A beep plays after each step finishes.

## Requirements

- Windows 10 or newer
- [AutoHotkey v2](https://www.autohotkey.com/)
- [scrcpy](https://github.com/Genymobile/scrcpy) (tested with 5.0.1)
- Android phone connected by USB cable (tested on Vivo Y33T, model V2146), unlocked

## Usage

1. Install AutoHotkey v2.
2. Connect the phone and start scrcpy in OTG mode:
   ```
   scrcpy --otg -s <serial>
   ```
   Find the serial with `adb devices`, or use your phone's USB serial if ADB is not available yet.
3. Download `usb-debug-helper.ahk` and double-click it (or right-click, then **Run Script**).
4. Make sure the scrcpy window title matches `WinName` in the script (default: `V2146`).
5. Press `F1`, `F2`, `F3`, `F4` in order, waiting for each beep.

## Configuration

All settings are variables at the top of `usb-debug-helper.ahk`:

- `WinName`: scrcpy window title
- `ShadeStartX/Y`, `ShadeEndX/Y`: drag path for the notification shade
- `GearX/Y`, `SearchBarX/Y`, `BuildNumX/Y`: click targets
- `BuildTaps`, `TapDelay`: Build number taps and delay (ms)
- `SearchText`: text typed into Settings search
- `DragSpeed`: drag speed (0 fast to 100 slow)

Coordinates are relative to the scrcpy window and depend on your phone's resolution and Android skin. Adjust them for your device. To find coordinates, run AutoHotkey's **Window Spy** (in the AHK start menu folder) and hover over the target.

## Limitations

- In OTG mode there is no video, so the coordinates must be known in advance.
- Layouts differ between phone brands and Android versions; you will likely need to tune values.
- The phone must be unlocked.

## Contributing

Issues and pull requests are welcome, especially coordinate presets for other phones.

## License

[MIT](LICENSE)
