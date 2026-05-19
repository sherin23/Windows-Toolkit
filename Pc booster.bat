@echo off
title PC Performance Booster
color 0A

echo ===============================
echo     BOOSTING PC PERFORMANCE
echo ===============================
echo.

echo Stopping unnecessary services...
net stop "SysMain" >nul 2>&1
net stop "DiagTrack" >nul 2>&1
net stop "WSearch" >nul 2>&1

echo.
echo Closing heavy background apps...
taskkill /f /im OneDrive.exe >nul 2>&1
taskkill /f /im Microsoft.Photos.exe >nul 2>&1

echo.
echo Cleaning temporary files...
del /s /f /q %temp%\. >nul 2>&1
del /s /f /q C:\Windows\Temp\. >nul 2>&1

echo.
echo Flushing memory and DNS cache...
ipconfig /flushdns >nul 2>&1

echo.
echo ===============================
echo      BOOST COMPLETED
echo ===============================
echo Restart your PC for best results.
pause