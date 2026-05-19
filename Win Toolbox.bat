@echo off
title Windows Admin Center
color 0A

:menu
cls
echo ===== WINDOWS ADMIN CENTER =====
echo.
echo 1. Task Manager
echo 2. Device Manager
echo 3. Services
echo 4. Registry Editor
echo 5. CMD
echo 6. Exit
echo.

set /p choice=Choose Option:

if %choice%==1 start taskmgr
if %choice%==2 start devmgmt.msc
if %choice%==3 start services.msc
if %choice%==4 start regedit
if %choice%==5 start cmd
if %choice%==6 exit

goto menu