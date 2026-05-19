@echo off
title Windows Auto Fix Tool
color 0A

echo Fixing system issues...
echo ==========================

echo.
echo Scanning system files...
sfc /scannow

echo.
echo Repairing Windows image...
DISM /Online /Cleanup-Image /RestoreHealth

echo.
echo Flushing DNS cache...
ipconfig /flushdns

echo.
echo Resetting network...
netsh int ip reset
netsh winsock reset

echo.
echo Done! Restart your PC for full effect.
pause