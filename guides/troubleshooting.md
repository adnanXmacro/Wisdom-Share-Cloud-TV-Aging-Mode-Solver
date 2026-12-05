# Troubleshooting

| Problem | Likely cause | What to try |
|---|---|---|
| ADB says "refused" or cannot connect | TV IP changed, phone not on the same Wi-Fi, ADB disabled on the TV | Re-check the TV's IP (router list). Make sure the phone is on Wi-Fi, not mobile data. Reconnect to `<TV_IP>:5555`. After a factory reset, re-enable ADB in the Factory Menu (DEBUG). |
| `getprop ro.product.model` shows my **phone** | You are in the app's local terminal | Open the app's remote/ADB shell for the TV instead. |
| `can't find service: window` (or similar) from a shell | You are on the phone's shell | Same as above. |
| "Connection Terminated / Stream closed" | The TV restarted part of its system after a package change | Wait a minute and reconnect. The IP may have changed. |
| Arrows / OK do nothing on the TV | You are on an HDMI/AV input with "no signal" | Press Home or run `am start -n com.cvte.tv.launcher.space/.MainActivity` and test on the home screen. |
| Remote does nothing and IR LED blinks constantly | `AgingService` is running | `am stopservice -n com.cvte.tv.api.impl/com.cvte.tv.api.cvte_at.aging.AgingService`, then check the LED. |
| LED blinks again after I force-stopped `com.cvte.tv.api.impl` | Force-stop restarted the aging service | Use only the `stopservice` command. |
| Aging comes back after every reboot | The aging flag is stored below Android | Factory reset (Method B, Step 2). Then, if it still returns, ask the seller for firmware. |
| Home screen has an ad window or floating ad | Launcher ad component | Press Back to close it. Ad cleanup is a separate step once the TV is stable. |
| Picture upside down or pink after a reset | Panel defaults restored | [post-reset-display-fix.md](post-reset-display-fix.md). |
| Stuck on the logo | First boot after a reset is slow (512 MB RAM) | Wait up to 10 minutes. Do not unplug. |
| A factory component opened a new test screen ("AT View") | Launched `com.cvte.factory.at/.job.StartActivity` | `am force-stop com.cvte.factory.at`, then start the launcher again. |

## Known uncertainties

- The reference TV came out of aging mode after a **combination** of steps (stop the service, clear some app data, reboot, then a factory reset through the remote's mouse). The exact step that cleared the stored flag was not isolated.
- The path to the reset option in Settings differs between firmware builds.
- The panel orientation value that fixes the picture can depend on how the panel is mounted.
- Other brands built on the same CVTE / MT5862 board may differ in package names.

If you have a TV where Method B does or does not work, please report it with the issue template.
