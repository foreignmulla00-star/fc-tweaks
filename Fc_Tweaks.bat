@echo off
::FC Tweaks free power plan v8 | Made and distributed by FC TWEAKS 2026
if not "%1" == "max" start /MAX cmd /c %0 max & exit/b

@echo off

:: Color Codes
set w=[97m
set p=[95m
set b=[96m
set o=[1m

:: Enabling ANSI Escape Sequences
Reg.exe add "HKCU\CONSOLE" /v "VirtualTerminalLevel" /t REG_DWORD /d "1" /f > nul

:: Enabling Delayed Expansion
setlocal EnabledelayedExpansion > nul

cls
chcp 65001 >nul 2>&1

echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.                                                                  %p%███████╗ ██████╗    ████████╗██╗    ██╗███████╗ █████╗ ██╗  ██╗███████╗
echo.                                                                  %p%██╔════╝██╔════╝    ╚══██╔══╝██║    ██║██╔════╝██╔══██╗██║ ██╔╝██╔════╝
echo.                                                                  %p%█████╗  ██║           ██║   ██║ █╗ ██║█████╗  ███████║█████╔╝ ███████╗
echo.                                                                  %p%██╔══╝  ██║           ██║   ██║███╗██║██╔══╝  ██╔══██║██╔═██╗ ╚════██║
echo.                                                                  %p%██║     ╚██████╗      ██║   ╚███╔███╔╝███████╗██║  ██║██║  ██╗███████║
echo.                                                                  %p%╚═╝      ╚═════╝      ╚═╝    ╚══╝╚══╝ ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝

echo.
echo. %w% Downloading FC Tweaks Free Power Plan V8... (You can find it in the C:\fc folder) %b%
echo.

chcp 437 >nul 2>&1

if not exist C:\fc mkdir C:\fc

curl -g -k -L -# -o "C:\fc\FC_Tweaks_Free_Power_Plan_V8.pow" "https://raw.githubusercontent.com/exm4L/exmresources/refs/heads/main/EXM_Free_Power_Plan_V8.pow"

powershell "& {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('Downloaded Power Plan successfully, Press OK To Apply it', 'FC TWEAKS', 'Ok', [System.Windows.Forms.MessageBoxIcon]::Information);}"

chcp 65001 >nul 2>&1

cls

echo.
echo.
echo.
echo.                                                                 %p%███████╗ ██████╗
echo.                                                                 %p%██╔════╝██╔════╝
echo.                                                                 %p%█████╗  ██║     
echo.                                                                 %p%██╔══╝  ██║     
echo.                                                                 %p%██║     ╚██████╗
echo.                                                                 %p%╚═╝      ╚═════╝
echo.
echo.

echo %w% Importing FC Tweaks Free Power Plan V8%b%

powercfg -import "C:\fc\FC_Tweaks_Free_Power_Plan_V8.pow"

chcp 437 >nul 2>&1

powershell "& {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('Imported Power Plan successfully, Press OK To continue', 'FC TWEAKS', 'Ok', [System.Windows.Forms.MessageBoxIcon]::Information);}"

timeout 3

powercfg.cpl

chcp 65001 >nul 2>&1

timeout 3

echo.
echo.
echo.
echo.                                                                                  %b%╔═══════════════════════════════════════════════════════════════╗
echo.                                                                                  %b%║      %w% * Operation Completed * Press any key to exit...        %b%║
echo.                                                                                  %b%╚═══════════════════════════════════════════════════════════════╝
echo.

pause > nul

exit