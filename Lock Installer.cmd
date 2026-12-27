@echo off
mode con: cols=85 lines=45
setlocal EnableExtensions EnableDelayedExpansion
title BitLocker Rightmenu Lock v0.79 [Installer]
color 0F

:: ===================================================================
::                   _____ _____ __    _____ __    __
::                  |__   |  |  |  |  |  _  |  |  |  |
::                  |   __|  |  |  |__|     |  |__|  |
::                  |_____|_____|_____|__|__|_____|__|
::
:: PROJECT: BitLocker Rightmenu Lock
:: VERSION: v0.79 by Zulali 12/12/2026
:: ===================================================================

:: Auto-elevate to Administrator
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

for /f %%A in ('"prompt $H &echo on &for %%B in (1) do rem"') do set "BS=%%A"

call :HEADER
echo.
echo   Setting up UAC-Free BitLocker Rightmenu Lock Drive...

set "PS_SCRIPT=%TEMP%\Build_SilentLock.ps1"

(
echo $code = @'
echo using System;
echo using System.Reflection;
echo using System.Management;
echo.
echo class Program {
echo     static void Main(string[] args^) {
echo         if (args.Length ^< 2^) return;
echo.
echo         if (args[0] == "trigger"^) {
echo             Type t = Type.GetTypeFromProgID("Schedule.Service"^);
echo             object svc = Activator.CreateInstance(t^);
echo             t.InvokeMember("Connect", BindingFlags.InvokeMethod, null, svc, null^);
echo             object folder = t.InvokeMember("GetFolder", BindingFlags.InvokeMethod, null, svc, new object[] { "\\" }^);
echo             object task = folder.GetType(^).InvokeMember("GetTask", BindingFlags.InvokeMethod, null, folder, new object[] { args[1] }^);
echo             task.GetType(^).InvokeMember("Run", BindingFlags.InvokeMethod, null, task, new object[] { null }^);
echo         }
echo         else if (args[0] == "lock"^) {
echo             ManagementScope scope = new ManagementScope(@"\\.\root\CIMV2\Security\MicrosoftVolumeEncryption"^);
echo             scope.Connect(^);
echo             ObjectQuery query = new ObjectQuery("SELECT * FROM Win32_EncryptableVolume WHERE DriveLetter = '" + args[1] + "'"^);
echo             using (ManagementObjectSearcher searcher = new ManagementObjectSearcher(scope, query^)^) {
echo                 foreach (ManagementObject vol in searcher.Get(^)^) {
echo                     vol.InvokeMethod("Lock", new object[] { true }^);
echo                 }
echo             }
echo         }
echo     }
echo }
echo '@
echo.
echo Add-Type -TypeDefinition $code -ReferencedAssemblies 'System.Management' -OutputAssembly 'C:\Windows\SilentLock.exe' -OutputType WindowsApplication
echo.
echo $principal = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive -RunLevel Highest
echo $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
echo.
echo foreach ($d in @('D','E','F'^)^) {
echo     $action = New-ScheduledTaskAction -Execute 'C:\Windows\SilentLock.exe' -Argument "lock ${d}:"
echo     Register-ScheduledTask -TaskName "BitLockerLock_$d" -Action $action -Principal $principal -Settings $settings -Force ^| Out-Null
echo }
) > "%PS_SCRIPT%"

powershell -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%"
set "PS_EXIT=%errorlevel%"
del "%PS_SCRIPT%" >nul 2>&1

if %PS_EXIT% neq 0 (
    echo   PowerShell failed with exit code %PS_EXIT%.
    echo.
    echo ===================================================================
    <nul set /p "=%BS%  Press any key to exit . . . "
    call :READ_KEY
    echo.
    exit /b %PS_EXIT%
)

if exist "%~dp0Enable_BitLocker_Rightmenu_Lock.reg" (
    reg import "%~dp0Enable_BitLocker_Rightmenu_Lock.reg" >nul 2>&1
)

echo   Feature installed successfully.
echo.
echo   Note: Right-click an unlocked D:, E:, or F: drive and click "Lock Drive".
echo.
echo ===================================================================
<nul set /p "=%BS%  Press any key to exit . . . "
call :READ_KEY
echo.
exit /b

:: ----------------------------------------------------------------------------
:: SUBROUTINES
:: ----------------------------------------------------------------------------

:HEADER
echo ===================================================================
echo                   _____ _____ __    _____ __    __
echo                  ^|__   ^|  ^|  ^|  ^|  ^|  _  ^|  ^|  ^|  ^|
echo                  ^|   __^|  ^|  ^|  ^|__^|     ^|  ^|__^|  ^|
echo                  ^|_____^|_____^|_____^|__^|__^|_____^|__^|
echo.
echo         BitLocker Rightmenu Lock v0.79 by Zulali 12/12/2026
echo.
echo ===================================================================
echo                          LOCK INSTALLATION
echo ===================================================================
exit /b

:READ_KEY
set "KEY="
for /f "usebackq delims=" %%K in (`powershell.exe -NoProfile -Command "$ign=@(16,160,161,17,162,163,18,164,165); do { $k=[System.Console]::ReadKey($true) } while ($ign -contains [int]$k.Key); if ($k.Key -eq 27) { 'ESC' } else { $k.KeyChar }" 2^>nul`) do (
    set "KEY=%%K"
)
exit /b
