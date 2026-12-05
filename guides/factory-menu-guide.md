# Factory Menu guide (and fixing the picture after a reset)

## Opening the Factory Menu

On the reference TV: from the home screen, press **Menu**, then type **1147** quickly.

The menu lists (top to bottom):

1. SHIPPING INIT: **do not use**
2. **AGING MODE**: **this is what starts aging mode. Do not select it.**
3. ADC ADJUST
4. PICTURE SETTING
5. SOUND SETTING
6. GENERAL SETTING
7. DEBUG
8. PANEL SETTING
9. EMC SETTING
10. SYSTEM INFO
11. SW UPGRADE
12. BOARD INIT: **do not use**

Below the list it shows board, version, build time, panel, HDCP key status, MAC, IP, serial number and Widevine level. Those lines are useful when asking a seller for firmware (see below). **Do not post your serial number or MAC address publicly.**

## Fixing an upside-down or mirrored picture after a factory reset

A reset can bring back the factory panel defaults, so the boot logo and home screen may appear **rotated 180 degrees** (upside down) or with odd colours until the saved settings are reloaded.

1. Open the Factory Menu (Menu, then 1147).
2. Go to **PANEL SETTING**.
3. Find the orientation option. On the reference TV it offered: *mirror*, *upside down*, *normal*, *left to right*.
4. Choose **Normal** and check the screen.
5. If the image is still wrong (or mirrored text appears), try the other options one at a time until the home screen reads correctly. A wall-mounted or ceiling-mounted panel may need a different value.
6. Leave the menu with **Back**. Do not change other entries.

If colours still look wrong afterwards, check **PICTURE SETTING**. Changes there only affect the picture.

## Turning ADB back on after a reset

1. Open the Factory Menu.
2. Go to **DEBUG**.
3. Set **ADB ENABLE** to **ON**.

(The DEBUG screen on the reference TV also had `UART DEBUG`, `SAVE LOGCAT ENABLE`, `BLUETOOTH DEBUG` and a backlight value. Leave those alone.)

## Information to give a seller if you need firmware

If Method B does not hold and the TV keeps returning to aging mode, ask the seller or brand for a **USB upgrade firmware** for your exact board:

- Board: `TP.SK518D.PB818` (use whatever your TV shows)
- SoC: MediaTek MT5862
- Panel: `HV320WHB-F56` (use yours)
- Build / version string shown in the menu (reference: `20221024_145714`)

The menu's **SW UPGRADE** entry is where a USB firmware file is normally loaded. Only flash firmware that the manufacturer or seller gave you for your exact board, because the wrong file can brick the TV.

> After a factory reset the picture is often flipped or the colours look inverted. Step-by-step fix: [post-reset-display-fix.md](post-reset-display-fix.md).
