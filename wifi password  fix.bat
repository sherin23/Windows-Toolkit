@echo off
title Saved WiFi Password Viewer
color 0A

echo =========================================
echo     Windows Already Saved Your WiFi
echo =========================================
echo.

echo Available WiFi Profiles:
netsh wlan show profiles

echo.
set /p wifi=Enter WiFi Name Exactly: 

echo.
echo Fetching Saved Password...
echo.

netsh wlan show profile name="%wifi%" key=clear | findstr "Key Content"

echo.
pause