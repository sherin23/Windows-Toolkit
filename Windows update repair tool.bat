@echo off
title Windows Update Repair Tool
color 0A

echo =====================================
echo   WINDOWS UPDATE REPAIR TOOL
echo =====================================
echo.

echo Stopping Windows Update services...
net stop wuauserv
net stop bits
net stop cryptsvc
net stop msiserver

echo.
echo Clearing corrupted update cache...
ren C:\Windows\SoftwareDistribution SoftwareDistribution.old
ren C:\Windows\System32\catroot2 catroot2.old

echo.
echo Restarting Windows Update services...
net start wuauserv
net start bits
net start cryptsvc
net start msiserver

echo.
echo Running system repair scan...
sfc /scannow

echo.
echo =====================================
echo Windows Update has been reset!
echo Restart your PC and check for updates.
echo =====================================

pause