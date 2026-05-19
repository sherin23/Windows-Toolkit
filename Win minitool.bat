@echo off
title Windows Mini Tool Menu
color 0A

:menu
cls
echo ================================
echo   WINDOWS MINI TOOL MENU
echo ================================
echo 1. Check Disk
echo 2. Scan System Files
echo 3. Repair System Files
echo 4. Full System Info
echo 5. Network Details
echo 6. Exit
echo ================================
set /p choice=Enter your choice:

if %choice%==1 goto chkdsk
if %choice%==2 goto scan
if %choice%==3 goto repair
if %choice%==4 goto sysinfo
if %choice%==5 goto network
if %choice%==6 exit

:chkdsk
echo Running Disk Check...
chkdsk
pause
goto menu

:scan
echo Scanning System Files...
sfc /scannow
pause
goto menu

:repair
echo Repairing Windows Image...
DISM /Online /Cleanup-Image /RestoreHealth
pause
goto menu

:sysinfo
echo Displaying System Info...
systeminfo
pause
goto menu

:network
echo Showing Network Details...
ipconfig /all
pause
goto menu