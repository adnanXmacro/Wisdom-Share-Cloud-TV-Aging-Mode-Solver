# Wisdom Share Smart Cloud TV: Post-Factory Reset Screen Flip & Color Repair Guide

**Issue:** Upside-down (inverted) display and abnormal/washed-out/distorted colors appearing immediately after performing a factory reset.  
**Root Cause:** A factory reset restores the universal motherboard's default firmware configuration, which often mismatches the physical LCD panel's bit-depth, LVDS color mapping, and orientation settings.  
**Tools Required:** Standard TV Remote Control.

---

## Step-by-Step Repair Procedure

### 1. Switch to a Standard Input Source
* Exit the main Android / Smart TV home screen.
* Press **Source / Input** on your remote and switch to **AV, HDMI, or TV** mode *(service codes frequently fail to register while on the smart launcher)*.

### 2. Open the Hidden Factory / Service Menu
* Press the **Menu** button on your remote, then immediately dial **`1147`**.
* *Alternative Codes (if `1147` does not respond):* Try **`Menu + 11147`** or **`Source + 2580`**.

### 3. Navigate to Panel Settings
* Use the **Up / Down** arrow buttons to highlight **Panel Setting** (or **General Setting** on certain board revisions).
* Press **OK / Enter** to open the submenu.

### 4. Fix the Upside-Down Screen (Mirror Mode)
* Scroll down and highlight **Mirror** (sometimes labeled **LVDS Mirror** or **Flip**).
* Press the **Left / Right** arrow buttons to toggle between **Normal / Off** and **Mirror / On** until the picture flips right-side up.

### 5. Fix Post-Reset Color Distortion (Bit Depth & LVDS Mapping)
When colors break after a factory reset on Wisdom Share boards, it is typically caused by a mismatch in **LVDS Map** or **Color Bit Depth (8-bit vs. 10-bit)**:
* **Step A — Adjust LVDS Map:**
  * Highlight **LVDS Map** (or **LVDS Format**).
  * Use the **Left / Right** arrow buttons to cycle through the options (**VESA**, **JEIDA**, or numeric presets `0`–`15`) until the negative/solarized colors disappear.
* **Step B — Check Panel Bit Depth (TI Mode / Bit Mode):**
  * If colors still look washed out, overly saturated, or grainy after changing **LVDS Map**, look for **LVDS Bit / TI Mode** (or **Color Depth**) in the same menu.
  * Toggle between **8-bit** and **10-bit** (or **TI Mode On/Off**) until skin tones and gradients look natural.
* **Step C — Check Odd/Even Swap (If Applicable):**
  * If vertical color bands or double-ghosted edges remain, toggle **LVDS Odd/Even** directly below the map setting.

### 6. Save Settings & Reboot
* Press **Exit** on your remote to close the service menu.
* Turn the TV **Off** using the remote's power button, unplug the power cord for 10 seconds, and turn it back **On** to permanently commit the panel parameters to NVRAM.

---

## Important Precautions
* **Do Not Trigger Aging / Burn-In Mode:** Avoid changing **Aging Mode** or cycling **Bit Depth** blindly if your panel does not support it, as it can trigger a full-screen Red/Green/Blue/White test loop.
* **Avoid Port Swap Unless Needed:** Do not alter **LVDS Port Swap** unless the image is split into halves, as toggling it on single-channel panels can cause a black screen.
* **Take a Photo First:** Before modifying any setting inside `Menu 1147`, snap a picture of the original values so you can revert to them if necessary.
