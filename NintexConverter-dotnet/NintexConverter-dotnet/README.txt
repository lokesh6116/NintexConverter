Nintex Converter - dotnet.exe version

This version has no NintexConverter.exe. It runs inside Microsoft's own signed dotnet.exe, so Windows does not
show "Unknown publisher" for the app.

Needs (once per PC, free from https://dotnet.microsoft.com/download/dotnet/10.0, x64):
  - .NET Desktop Runtime 10
  - ASP.NET Core Runtime 10
Check with:  dotnet --list-runtimes   (look for Microsoft.WindowsDesktop.App 10.x and Microsoft.AspNetCore.App 10.x)

Start it:
  - Double-click "Start Nintex Converter.cmd", or
  - Double-click "Create shortcuts.cmd" once: it adds Nintex Converter (with its icon) to the Start menu and the
    desktop. Start it from there, and pin it to the taskbar (right-click > Pin to taskbar).
  - You can also pin the open window: right-click its taskbar button > Pin to taskbar. It starts Nintex Converter
    again (not a bare "dotnet").
  The app opens in its own window; the console window hides itself.

If you received this as a zip download or email attachment: before unzipping, right-click the zip >
Properties > tick Unblock > OK. Otherwise Windows marks every file as downloaded and may ask about the .cmd
file (the shortcut above avoids that too).

Same features as the .exe version: Power Platform sign-in, environment picker, convert, package, Import now.
Settings and sign-in are kept in %LOCALAPPDATA%\Nintex Converter.
