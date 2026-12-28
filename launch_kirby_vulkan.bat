@echo off
setlocal
set AZAHAR_PROFILE=kirby
node "%~dp0scripts\launch_chrome_vulkan.cjs"
if errorlevel 1 pause
