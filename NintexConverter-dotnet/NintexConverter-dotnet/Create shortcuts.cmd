@echo off
rem Adds "Nintex Converter" to the Start menu and the desktop, with its icon.
rem Pin it from either place (right-click > Pin to taskbar), or pin the open window.
setlocal
set "APP=%~dp0app"
set "DN=%ProgramFiles%\dotnet\dotnet.exe"
if not exist "%DN%" for /f "delims=" %%d in ('where dotnet 2^>nul') do if not exist "%DN%" set "DN=%%d"
if not exist "%DN%" (echo dotnet.exe wasn't found. Install the .NET 10 Desktop Runtime and ASP.NET Core Runtime first. & pause & exit /b 1)
powershell -NoProfile -Command ^
  "$s = New-Object -ComObject WScript.Shell;" ^
  "foreach ($p in @([Environment]::GetFolderPath('Programs'), [Environment]::GetFolderPath('Desktop'))) {" ^
  "  $l = $s.CreateShortcut((Join-Path $p 'Nintex Converter.lnk'));" ^
  "  $ch = Join-Path $env:SystemRoot 'System32\conhost.exe'; $dll = [char]34 + (Join-Path $env:APP 'NintexConverter.dll') + [char]34;" ^
  "  if (Test-Path $ch) { $l.TargetPath = $ch; $l.Arguments = '--headless ' + [char]34 + $env:DN + [char]34 + ' ' + $dll } else { $l.TargetPath = $env:DN; $l.Arguments = $dll };" ^
  "  $l.WorkingDirectory = $env:APP; $l.IconLocation = (Join-Path $env:APP 'app.ico') + ',0'; $l.WindowStyle = 7;" ^
  "  $l.Description = 'Nintex Converter'; $l.Save() }"
if errorlevel 1 (echo Couldn't create the shortcuts. & pause & exit /b 1)
echo Added Nintex Converter to the Start menu and the desktop.
timeout /t 3 >nul
