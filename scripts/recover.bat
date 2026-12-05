@echo off
REM Wisdom Share Cloud TV Aging Mode Solver - ADB recovery (Windows)
REM Usage: recover.bat <TV_IP> [--clear]
REM Requires adb.exe (Android platform-tools) on PATH and ADB enabled on the TV.

if "%~1"=="" (
  echo usage: %~nx0 ^<tv-ip^> [--clear]
  exit /b 1
)
set TARGET=%~1:5555

echo Connecting to %TARGET% ...
adb connect %TARGET%
adb -s %TARGET% shell getprop ro.product.model

adb -s %TARGET% shell am stopservice -n com.cvte.tv.api.impl/com.cvte.tv.api.cvte_at.aging.AgingService
adb -s %TARGET% shell am force-stop com.mediatek.bootvideo
adb -s %TARGET% shell am force-stop com.cvte.factory.at
adb -s %TARGET% shell am start -n com.cvte.tv.launcher.space/.MainActivity

echo.
echo Aging service status (nothing printed below means not running):
adb -s %TARGET% shell "dumpsys activity services | grep -i aging"

if /I "%~2"=="--clear" (
  echo Clearing saved data of factory apps ...
  adb -s %TARGET% shell pm clear com.cvte.factory.service
  adb -s %TARGET% shell pm clear com.cvte.factory.at
  adb -s %TARGET% shell pm clear com.cvte.tv.api.impl
)

echo.
echo Done. Next: press the remote's mouse button, open Settings, then Reset / Factory reset.
echo Do not unplug the TV during the reset (first boot can take 5-10 minutes).
