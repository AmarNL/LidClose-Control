@echo off
setlocal

:menu
cls
echo ============================================
echo   Laptop Keep-Awake / Lid Close Control
echo ============================================
echo.
echo Current Lid Close Action (0x0=Do nothing, 0x1=Sleep):
powercfg /qh SCHEME_CURRENT SUB_BUTTONS LIDACTION | findstr /I /C:"Current AC" /C:"Current DC"
echo.
echo Current Idle Sleep Timeout (0x0=Never, 0x12c=5m, 0xb4=3m):
powercfg /qh SCHEME_CURRENT SUB_SLEEP STANDBYIDLE | findstr /I /C:"Current AC" /C:"Current DC"
echo.
echo   [1] Keep laptop ON when lid is closed (Lid: Do nothing, Sleep: Never)
echo   [2] Normal sleep mode (Lid: Sleep, Sleep: 5m AC / 3m DC)
echo   [3] Exit
echo.
choice /C 123 /N /M "Select an option (1, 2, or 3): "

if errorlevel 3 goto end
if errorlevel 2 goto sleep_mode
if errorlevel 1 goto keep_on

:keep_on
powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 0
powercfg /setdcvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 0
powercfg /setacvalueindex SCHEME_CURRENT SUB_SLEEP STANDBYIDLE 0
powercfg /setdcvalueindex SCHEME_CURRENT SUB_SLEEP STANDBYIDLE 0
powercfg /setactive SCHEME_CURRENT
echo.
echo [OK] Laptop will stay ON when lid is closed and will not sleep on idle.
goto verify

:sleep_mode
powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 1
powercfg /setdcvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 1
powercfg /setacvalueindex SCHEME_CURRENT SUB_SLEEP STANDBYIDLE 300
powercfg /setdcvalueindex SCHEME_CURRENT SUB_SLEEP STANDBYIDLE 180
powercfg /setactive SCHEME_CURRENT
echo.
echo [OK] Restored normal sleep mode (Lid: Sleep, Idle: 5m AC / 3m DC).
goto verify

:verify
echo.
echo Lid Close Action:
powercfg /qh SCHEME_CURRENT SUB_BUTTONS LIDACTION | findstr /I /C:"Current AC" /C:"Current DC"
echo Idle Sleep Timeout:
powercfg /qh SCHEME_CURRENT SUB_SLEEP STANDBYIDLE | findstr /I /C:"Current AC" /C:"Current DC"
echo.
pause
goto menu

:end
endlocal
