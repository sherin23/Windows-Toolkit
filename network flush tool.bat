@echo off
title Network Fix Tool

netsh int ip reset
netsh winsock reset
ipconfig /flushdns

echo Network repaired!
pause