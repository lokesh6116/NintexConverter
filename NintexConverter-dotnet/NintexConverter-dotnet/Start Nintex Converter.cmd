@echo off
rem Starts Nintex Converter through Microsoft's signed dotnet.exe.
setlocal
set "APP=%~dp0app\NintexConverter.dll"
set "DN="
if exist "%ProgramFiles%\dotnet\dotnet.exe" set "DN=%ProgramFiles%\dotnet\dotnet.exe"
if not defined DN for /f "delims=" %%d in ('where dotnet 2^>nul') do if not defined DN set "DN=%%d"
if not defined DN goto :missing
"%DN%" --list-runtimes | findstr /c:"Microsoft.WindowsDesktop.App 10." >nul || goto :missing
"%DN%" --list-runtimes | findstr /c:"Microsoft.AspNetCore.App 10." >nul || goto :missing
rem conhost --headless runs it with no console window or Terminal tab (Windows 10 and 11).
if exist "%SystemRoot%\System32\conhost.exe" (start "" "%SystemRoot%\System32\conhost.exe" --headless "%DN%" "%APP%" %*) else (start "Nintex Converter" /min "%DN%" "%APP%" %*)
exit /b 0
:missing
echo Nintex Converter needs two free Microsoft runtimes (version 10, x64):
echo   1. .NET Desktop Runtime 10
echo   2. ASP.NET Core Runtime 10
echo Download both from https://dotnet.microsoft.com/download/dotnet/10.0  (or ask IT to install them).
echo.
pause
exit /b 1
