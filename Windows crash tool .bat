@echo off
title Windows Repair Tool


sfc /scannow 
DISM /Online /Cleanup-Image /RestoreHealth

echo Repair completed!
pause