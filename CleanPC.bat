@echo off
setlocal EnableExtensions
title Ultimate PC Cleanup v2.0
color 0A

::====================================================
:: Check for Administrator
::====================================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo.
    echo ==========================================
    echo   Please run this script as Administrator.
    echo ==========================================
    pause
    exit /b
)

echo.
echo ==========================================
echo        Ultimate PC Cleanup Started
echo ==========================================
echo.

::----------------------------------------------------
:: User Temp
::----------------------------------------------------
echo [1/7] Cleaning User Temp...
del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" >nul 2>&1

::----------------------------------------------------
:: Windows Temp
::----------------------------------------------------
echo [2/7] Cleaning Windows Temp...
del /f /s /q "%windir%\Temp\*" >nul 2>&1
for /d %%D in ("%windir%\Temp\*") do rd /s /q "%%D" >nul 2>&1

::----------------------------------------------------
:: Empty Recycle Bin
::----------------------------------------------------
echo [3/7] Emptying Recycle Bin...
PowerShell -NoProfile -Command "Clear-RecycleBin -Force" >nul 2>&1

::----------------------------------------------------
:: Flush DNS Cache
::----------------------------------------------------
echo [4/7] Flushing DNS Cache...
ipconfig /flushdns >nul 2>&1

::----------------------------------------------------
:: Windows Component Cleanup
::----------------------------------------------------
echo [5/7] Cleaning Windows Components...
DISM /Online /Cleanup-Image /StartComponentCleanup >nul 2>&1

::----------------------------------------------------
:: Windows Update Cache
::----------------------------------------------------
echo [6/7] Resetting Windows Update Cache...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
rd /s /q "%windir%\SoftwareDistribution" >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1

::----------------------------------------------------
:: Shutdown WSL
::----------------------------------------------------
echo [7/7] Shutting down WSL...
wsl --shutdown >nul 2>&1

echo.
echo ==========================================
echo        Cleanup Completed Successfully!
echo ==========================================
echo.

pause
exit