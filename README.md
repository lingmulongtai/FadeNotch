<p align="center">
  <img src="DynamicNotch/Resources/Assets.xcassets/AppIcon.appiconset/logo256.png" alt="FadeNotch icon" width="112" />
</p>

<h1 align="center">FadeNotch</h1>

<p align="center">
  A live notch for macOS that opens into clear glass, fading from the black of the notch.<br />
  <a href="README.ja.md">日本語</a> · <a href="https://github.com/lingmulongtai/FadeNotch/releases/latest">Download</a>
</p>

FadeNotch is a fork of [DynamicNotch](https://github.com/jackson-storm/DynamicNotch) by jackson-storm. It keeps DynamicNotch's features and changes how the open notch looks: solid black at the top, where it meets the real notch, and refractive Liquid Glass toward the bottom.

## What this fork changes

- **Glass notch.** The closed notch stays solid black. As it opens, the black fades into glass that bends whatever is behind it.
- **Glass settings** in Settings → Notch, with a live preview: on/off, clear or frosted, tint (0–100%, default 0%), fade length (50–150%) and text shadow (0–100%).
- **Language follows your Mac.** Missing text falls back to English instead of Russian, and Japanese is complete, including inside the notch.
- **Restores your screenshot folder on quit.**
- **Separate app.** FadeNotch has its own bundle identifier, settings and update check, so it can sit next to DynamicNotch. Run only one of them at a time.

The notch stays solid black on the lock screen, and everywhere when Reduce Transparency is on in macOS.

## Features from DynamicNotch

- Now Playing with artwork, lyrics and controls
- Downloads, AirDrop, file tray, timer, calendar and screen recording
- Volume, brightness and keyboard HUDs
- Battery, Bluetooth, Wi-Fi, VPN, Focus and hotspot alerts
- Lock-screen media and live activities
- Swipe and drag gestures
- A floating capsule on displays without a notch

## Requirements

macOS 26 or later.

## Install

1. Download the DMG from [Releases](https://github.com/lingmulongtai/FadeNotch/releases/latest) and drag FadeNotch to Applications.
2. Open it once. macOS blocks it, because the app is not signed with an Apple Developer ID or notarized.
3. Go to System Settings → Privacy & Security and click **Open Anyway**.
4. Quit DynamicNotch if it is running.

Because of the same missing signature, macOS may ask for permissions such as Accessibility again after an update.

## Build from source

```bash
git clone https://github.com/lingmulongtai/FadeNotch.git
cd FadeNotch
open DynamicNotch.xcodeproj
```

Run the `DynamicNotch` scheme with Xcode 26 or later. The project, scheme and source folders keep their original names so that upstream changes stay easy to merge. `./build_dmg.sh` makes a DMG.

## Credits

- [DynamicNotch](https://github.com/jackson-storm/DynamicNotch) by jackson-storm: the app this is built on. To support its author, see the [Support section](https://github.com/jackson-storm/DynamicNotch#-support) of the original project.
- [DynamicBar](https://github.com/KAG1O/DynamicBar) by KAG1O: the inspiration for the fading glass look. FadeNotch contains no code or assets from DynamicBar and is not affiliated with it.
- [Lottie for iOS](https://github.com/airbnb/lottie-ios), [LRCLIB](https://lrclib.net), [Lyrics.ovh](https://lyrics.ovh) and [mediaremote-adapter](https://github.com/ungive/mediaremote-adapter), used by DynamicNotch.

## License

[GNU General Public License v3.0](LICENSE), the same as DynamicNotch. Modified from DynamicNotch since December 2026; the commit history lists every change.
