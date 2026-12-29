# ACRES Guardian for Flipper Zero

ACRES Guardian checks for persistent radio signals, active card readers and possible trackers. Its Sub-GHz radio only receives. **An alert alone cannot confirm surveillance.**

## Momentum

Open **Main menu → ACRES Guardian**. The app runs from flash. No separate `.fap` is needed. The SD card holds settings and findings.

If you use a custom menu, choose **Momentum → Interface → Mainmenu → Add Item → Main App → ACRES Guardian**.

This [native port](../applications/main/acres_guardian/) is based on [ACRES Guardian 1.11](https://github.com/thelandboss/acres_guardian/tree/5dc478e48f5a6089cf67f3bfbeb162366d065778) by H.E. Alex Judah ([MIT](../applications/main/acres_guardian/LICENSE)). It opens directly to the tools.

The **Board alerts** menu includes the Bluetooth checks below, a Wi-Fi deauthentication alarm and camera motion alerts. It omits general network and device discovery. The log saves board alert summaries without raw board output or device addresses.

English labels stay in flash. Selecting Spanish, French or Portuguese uses up to 2.5 KiB of RAM for that language while Guardian is open. Loading a translation briefly uses up to 5 KiB in total for the labels and decoder. Help unpacks into the text box when opened.

The [Short by Flipper One Development](https://www.youtube.com/shorts/1VI4cWPdhfw) shows Bug Sweep starting. It describes the other checks without showing a confirmed detection.

## Room checks

| [0:13 · Bug Sweep](https://www.youtube.com/watch?v=1VI4cWPdhfw&t=13s) | [0:19 · Sentry Mode](https://www.youtube.com/watch?v=1VI4cWPdhfw&t=19s) |
| --- | --- |
| ![Bug Sweep starting its first pass across 551 frequency steps](images/acres_guardian/bug_sweep.png) | ![Sentry Mode listing three signals and zero new detections](images/acres_guardian/sentry_mode.png) |
| **What's transmitting now?** Bug Sweep repeatedly checks three Sub-GHz bands and lists persistent signals by frequency and strength. | **What changed while I was away?** Sentry learns the room's usual signals over 30 passes, then logs and alerts on new persistent signals. |
| Press **OK** to follow the strongest result. A longer bar and faster clicks mean a stronger signal. Press **OK** again to resume sweeping. | The screen lists three signals yet shows `New: 0`. A transmitter already active during learning can count as part of the room's normal activity. |

## Other checks in the Short

| Mode | What the result means |
| --- | --- |
| [0:23 · Reader detection](https://www.youtube.com/watch?v=1VI4cWPdhfw&t=23s) | Separate modes warn when the back of the Flipper is near an active NFC (13.56 MHz) or RFID (125 kHz) reader. The RFID view also shows frequency. A field alone cannot tell you whether a card was read. |
| [0:29 · Car Check](https://www.youtube.com/watch?v=1VI4cWPdhfw&t=29s) | With phones off, the app counts bursts on some cellular bands. These could come from a tracker reporting its location or from ordinary cellular equipment. [Car Check](https://github.com/thelandboss/acres_guardian/blob/5dc478e48f5a6089cf67f3bfbeb162366d065778/ag_tools.c#L972-L980) misses offline loggers and devices transmitting outside those bands. |
| [0:35 · Bluetooth checks](https://www.youtube.com/watch?v=1VI4cWPdhfw&t=35s) | Flags possible AirTags, Meta smart glasses and Bluetooth card skimmers. These checks require a **Bluetooth-capable ESP32 running Marauder**. Flipper's official Wi-Fi Devboard supports Wi-Fi only. |

The room, reader and car checks use the Flipper's built-in hardware. [Alert settings](https://github.com/thelandboss/acres_guardian/blob/5dc478e48f5a6089cf67f3bfbeb162366d065778/acres_guardian.c#L64-L83) offer vibration and light, light only or silent mode. Even in silent mode, the app saves timestamped findings to `/ext/apps_data/acres_guardian/findings.log` on the SD card.

## Beyond the Short

- **Quick Sweep** checks Sub-GHz activity, both reader types and infrared in about 18 seconds.
- **Spectrum** shows live signal peaks. **Sub-GHz Monitor** watches 12 regional channels and flags possible interference.
- **Card and sleeve checks** identify your card type and test whether a wallet blocks it. **IR Watch** displays infrared remote commands.
- **Optional boards** add a Wi-Fi attack alarm or motion alerts from an ESP32-CAM running the Guardian camera sketch. The GPIO screen shows pin states and controls 5 V power.

## Rebuilding

Edit labels in [translations.json](../applications/main/acres_guardian/text/translations.json). Each row contains English, Spanish, French and Portuguese, in that order. Keep the English key and any printf placeholders in sync with the app. The [help pages](../applications/main/acres_guardian/text/) use the same four languages.

After changing the app or its text, [regenerate the assembly](../asm/ReadMe.md#after-changing-c-code), then [rebuild the machine image](../machine/ReadMe.md#making-it-again). The build packs the text automatically. Run `./fbt updater_minpackage DIST_SUFFIX=mntm-compact ARGS=--noclean` to create the binary and update archive in `dist/f7-C/`.

The firmware-only update requires an F7 device with matching BLE Light radio firmware and SD resources. It leaves both in place.

[In-app help](https://github.com/thelandboss/acres_guardian/blob/5dc478e48f5a6089cf67f3bfbeb162366d065778/acres_guardian.c#L672-L738) · [Screen images by H.E. Alex Judah](https://github.com/thelandboss/acres_guardian/blob/5dc478e48f5a6089cf67f3bfbeb162366d065778/screenshots/HOW-TO-TAKE.md) ([MIT](images/acres_guardian/LICENSE))
