# Method B: no power button (ADB recovery, then factory reset)

This is the sequence that recovered the reference TV (Wisdom Share Smart Cloud TV, board `TP.SK518D.PB818`).

## What you need

- An Android phone on the **same Wi-Fi network** as the TV (or a computer with `adb`).
- The **TV's IP address**. Find it in your router's connected-devices list, in a TV remote app, or in the Factory Menu's system info. It can change after a reboot.
- **ADB enabled on the TV.** On the reference TV it was already ON (Factory Menu, DEBUG, `ADB ENABLE`: ON).
- One ADB client that opens a shell **on the TV**: an Android ADB app with a *remote* shell option, Termux with `android-tools`, or a PC with Android platform-tools.

## Step 0: Connect

1. In your ADB app, enter the TV's IP and port `5555`. Leave "pairing code" **off**.
2. Tap Connect. If the TV shows "Allow USB debugging?", accept it (use "Always allow" if you can).
3. Open a shell **on the TV**, not the phone's own terminal. Many apps have a "Local Terminal" that runs on the phone itself. That is the wrong one.
4. Verify:

```
getprop ro.product.model
```

- `SMART_TV` (and a prompt like `mt5862_512m:/ $`) means you are on the TV.
- Your phone's model name means you are on the phone. Reconnect and open the remote shell.

If the connection is refused, the TV's IP has probably changed. Re-check it.

## Step 1: Get out of Aging View and bring the home screen forward

Type each command on its own line, **including the command name** (typing only `com.cvte.tv.launcher.space/.MainActivity` gives "not found").

```
am stopservice -n com.cvte.tv.api.impl/com.cvte.tv.api.cvte_at.aging.AgingService
am force-stop com.mediatek.bootvideo
am force-stop com.cvte.factory.at
am start -n com.cvte.tv.launcher.space/.MainActivity
```

What you may see, and what it means:

| Output | Meaning |
|---|---|
| `Service stopped` | The aging service was running and is now stopped |
| `Service not stopped: was not running` | Fine, it was already stopped |
| `Warning: Activity not started, intent has been delivered to currently running top-most instance` | Success: the launcher was brought to the front |
| `Warning: Activity not started, its current task has been brought to the front` | Success, same thing |

The RGB / red "Aging View" screen should disappear and the normal home screen should show.

> The aging screen can be drawn by `com.mediatek.bootvideo` (on the reference TV, `BootVideoMainActivity` was the focused window during aging) while the aging logic runs in `AgingService`. That is why both are handled.

## Step 2: Factory reset using the remote's mouse

1. On the remote, press the **mouse** button to bring up the cursor.
2. Move the cursor to **Settings** and open it.
3. Find **Reset** / **Factory reset** (the wording varies; on the reference TV it was found under the system reset option).
4. Confirm the reset.
5. **Do not unplug the TV.** The first boot after a reset can take **5 to 10 minutes**, and the logo may appear upside down or in strange colours (see [factory-menu-guide.md](factory-menu-guide.md)).

**Test input on the home screen, not on HDMI/AV with "no signal".** Arrow and OK keys do nothing on an empty input, which can look like a dead remote.

## Step 2b: If the remote is unresponsive

Symptoms: the arrows, OK and Back do nothing, the pointer will not appear, and the **IR receiver LED blinks constantly**. (Normal behaviour is: LED steady or off, with one blink per key press.)

1. Check whether the aging service is running:

```
dumpsys activity services | grep -i aging
```

If it prints a `ServiceRecord ... AgingService` line, it is running.

2. Stop it:

```
am stopservice -n com.cvte.tv.api.impl/com.cvte.tv.api.cvte_at.aging.AgingService
```

3. Watch the IR LED. On the reference TV it **stopped blinking** right after this command. After that, the remote's buttons and mouse reached the TV.
4. Continue with the factory reset from Step 2.

If the service keeps coming back, do **not** `force-stop com.cvte.tv.api.impl`. That restarts it. Repeat the single `stopservice` command, or continue to the optional step below.

## Step 3 (optional, observed to coincide with recovery): clear the factory apps' saved data

On the reference TV, after these commands the TV rebooted **without** returning to aging mode:

```
pm clear com.cvte.factory.service
pm clear com.cvte.factory.at
pm clear com.cvte.tv.api.impl
```

`pm clear` on `com.cvte.tv.api.impl` may reset some TV settings. It is not proven that these commands are what cleared the flag, so treat them as a reasonable extra step, not a guaranteed fix. The factory reset in Step 2 is the reliable way to wipe the stored state.

## After the reset

- The picture may be **upside down or off-colour** until you set the panel orientation. See [factory-menu-guide.md](factory-menu-guide.md).
- **ADB may be OFF again.** Turn it on in the Factory Menu (DEBUG, `ADB ENABLE`: ON) if you want to keep using it.
- Apps you disabled earlier (burn app, boot video, ad packages) are likely **re-enabled**.
- The date and time may be wrong. Set them in Settings.

## What did NOT work on its own (tried and recorded)

- Stopping only `com.cvte.tv.burn` or disabling it: no visible change.
- `input keyevent` Home / arrows / OK sent from ADB while aging was active: ignored. (`am start` of the launcher worked, though.)
- Stopping the aging service and disabling `com.cvte.tv.burn` and `com.mediatek.bootvideo`, then **rebooting**: aging mode came back at least once. The flag survives power cycles until the reset.
- `appops set com.cvte.tv.api.impl SYSTEM_ALERT_WINDOW deny` (plus a force-stop): did not help, and the force-stop made the aging service start again.
- `pm disable` on the `AgingService` component: "Shell cannot change component state" (needs more privilege).
- Launching Factory Menu components directly: `com.cvte.fac.menu` has no launchable activity, and `com.cvte.factory.at/.job.StartActivity` opens an "AT View" test screen instead.
