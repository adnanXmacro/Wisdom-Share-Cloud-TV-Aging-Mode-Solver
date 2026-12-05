# Wisdom Share Cloud TV: Aging Mode Solver

[![Open the interactive guide](https://img.shields.io/badge/Open%20the%20interactive%20guide-start%20here-1d4ed8?style=for-the-badge)](https://adnanxmacro.github.io/Wisdom-Share-Cloud-TV-Aging-Mode-Solver/)

Get a **Wisdom Share Smart Cloud TV** (CVTE board, MediaTek MT5862, Cloud TV OS) out of **Aging View** / aging mode, even if the TV has **no power button**. Fixed 4 of 4 TVs tried so far.

**Your TV shows:** colours cycling, or a red screen labelled "Aging View" with an "Escape Time" counter. The remote does nothing and the IR light blinks nonstop.

## Pick your fix

| Your TV | Guide |
|---|---|
| Has a power button | [Hold it for 10 seconds](guides/method-a-power-button.md) |
| No power button | [ADB, then factory reset](guides/method-b-adb-recovery.md) |
| Picture upside down or colours odd after a reset | [Fix the display](guides/post-reset-display-fix.md) |

## No power button: the short version

1. **Connect** an ADB app to `<TV_IP>:5555` and open the shell **on the TV** (`getprop ro.product.model` must print `SMART_TV`, not your phone).
2. **Leave Aging View:**
```
am stopservice -n com.cvte.tv.api.impl/com.cvte.tv.api.cvte_at.aging.AgingService
am force-stop com.mediatek.bootvideo
am force-stop com.cvte.factory.at
am start -n com.cvte.tv.launcher.space/.MainActivity
```
3. **Remote still dead?** Run the `stopservice` line again. When the IR light stops blinking, the remote works.
4. **Factory reset:** press the remote's mouse button, open Settings, choose Reset, confirm. Don't unplug. First boot takes 5 to 10 minutes.
5. **Flipped picture or odd colours?** That's normal after a reset. Follow [the display fix](guides/post-reset-display-fix.md).

## Never do this

- Don't open **Aging Mode**, **Shipping Init** or **Board Init** in the factory menu.
- Don't `force-stop` or disable `com.cvte.tv.api.impl` (it restarts the aging service).
- Don't unplug the TV before the reset: aging returns on every boot until then.

## More

- [Factory menu guide](guides/factory-menu-guide.md), [package reference](guides/package-reference.md), [troubleshooting](guides/troubleshooting.md)
- Helper scripts: [`scripts/recover.sh`](scripts/recover.sh), [`scripts/recover.bat`](scripts/recover.bat), [copy-paste commands](scripts/adb-shell-commands.txt)
- Reference unit: board `TP.SK518D.PB818`, MT5862, 512 MB RAM, panel `HV320WHB-F56`, build `20221024_145714`. Other CVTE-based TVs may differ. Reports welcome via the issue template.
- Same TVs show ads in the launcher. Fix aging first, then see [CleanYourTV](https://github.com/Gathin23/cleanyourtv).

**Maintainer:** [adnanXmodzZz](https://github.com/adnanXmacro). See [CONTRIBUTORS.md](CONTRIBUTORS.md).

**Disclaimer:** unofficial, as is, no warranty, not affiliated with Wisdom Share, CVTE, MediaTek or Samsung. A factory reset erases settings, apps and Wi-Fi. A TV that boots into aging mode is a factory fault, so check your warranty first.

**Keywords:** Wisdom Share TV aging mode, Aging View, Escape Time, TV stuck in aging mode, TV colours cycling, TV red screen, smart cloud TV, Cloud TV OS, CVTE, TP.SK518D.PB818, MT5862, factory menu 1147, TV no power button, hold power button 10 seconds, ADB TV recovery, AgingService.

**Topics:** `tv-aging-mode` `aging-mode` `smart-tv` `android-tv` `adb` `adb-shell` `factory-menu` `cvte` `mediatek` `mt5862` `wisdom-share` `cloud-tv` `troubleshooting` `tv-repair` `factory-reset` `burn-in-mode` `tv-stuck` `no-power-button` `remote-control` `fix-guide`
