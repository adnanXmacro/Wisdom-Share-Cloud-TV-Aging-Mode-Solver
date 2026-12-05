# Package and service reference

Names seen on the reference TV (`mt5862_512m`). The **role** column is partly inferred from names and logs, so treat it as a guide, not documentation.

| Package / service | What it appears to do | Safe to stop? | Safe to disable? |
|---|---|---|---|
| `com.cvte.tv.api.impl` (`...cvte_at.aging.AgingService`) | System app that contains the aging service and a system overlay window. Starts aging behaviour at boot when the flag is set. | Stop only the **service** with `am stopservice`. Avoid `force-stop` (it restarts). | **No.** Core TV API; also cannot disable just the service from the shell. |
| `com.mediatek.bootvideo` (`BootVideoMainActivity`) | Boot-video screen. Was the focused window during aging. | Yes | Worked on the reference TV (undo with `pm enable`) |
| `com.cvte.tv.burn` | Burn-in test app. | Yes | Worked, but did not fix aging alone |
| `com.cvte.factory.at` (`.job.StartActivity`, `.job.MainService`) | Factory auto-test. Launching it opens an "AT View" screen. | Yes | Not needed |
| `com.cvte.factory.service` (`KeyService`, `MainService`, action `android.intent.action.CVTEFACSERVICE`) | Factory key handling service. Possibly involved in the Menu + 1147 sequence. | Yes | Avoid |
| `com.cvte.fac.menu` | Has no launchable activity; starts at boot. Likely draws the Factory Menu overlay. | Yes | Avoid |
| `com.cvte.tv.launcher.space` | The home-screen launcher. Also loads a floating ad window. | Only to refresh the home screen | **No** |
| `com.cvte.tv.globalui` | TV on-screen UI layer | Avoid | **No** |
| `com.cvte.tvservice`, `com.cvte.tv.ucservice` | TV services | Avoid | **No** |
| `com.cvte.ad.spider`, `com.cvte.gaia.ad.service` | Ad packages | Yes | Worked on the reference TV |
| `vendor.mediatek.tv.mtktvfactory@1.0-service`, `factory_svc` | Native root services for factory data. Probably where the aging flag lives. | Not from ADB shell | Not from ADB shell |

## Properties seen (read-only)

```
ro.CVT_EN_AGING_ONYL_RGB = 0
ro.CVT_EN_ENTER_AGING_POWEROFF = 0
ro.CVT_EN_FI_RESET_AGING = 0
ro.CVT_EN_APP_REMOTE_BURN = 1     <- firmware allows a remote key combo to start burn/aging
```

These are `ro.*` and cannot be changed from an ADB shell.

## Useful read-only checks

```
getprop ro.product.model
dumpsys window | grep -i -E "mCurrentFocus|mFocusedApp"
dumpsys activity activities | grep -i mResumedActivity
dumpsys activity services | grep -i aging
ps -A | grep -i -E "aging|burn|factory|cvte"
pm list packages | grep -i -E "cvte|mediatek|factory|burn|aging"
```
