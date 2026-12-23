# HotKey Manager

A native Windows desktop utility for creating global keyboard shortcuts that launch URLs, applications, files, or user-configured commands.

## Requirements

- Windows 10 or Windows 11
- Visual Studio 2022 Build Tools with the Desktop development with C++ workload
- Windows SDK with Direct2D and DirectWrite headers/libraries

## Build

Open a Developer PowerShell for Visual Studio, then run:

```powershell
cd src
./build.ps1
```

The executable is created as `src/HotKeyManager.exe`.

## Configuration and behavior

The application stores its shortcut configuration in `%USERPROFILE%\.hotkey_manager.ini`. Closing the main window minimizes the app to the notification area; use the tray menu to exit.

Commands configured as actions are executed through `cmd.exe /c`. Only add commands you trust. Global shortcuts may conflict with other applications or Windows itself.

## CI

GitHub Actions compiles the application with MSVC on Windows. The workflow currently validates compilation, not interactive behavior, global shortcut registration, DPI scaling, or tray lifecycle.
