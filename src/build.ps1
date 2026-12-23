$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot
try {
    cl /nologo /std:c++17 /EHsc /O2 /DUNICODE /D_UNICODE /W4 main.cpp /link /SUBSYSTEM:WINDOWS /OUT:HotKeyManager.exe user32.lib gdi32.lib shell32.lib ole32.lib d2d1.lib dwrite.lib comdlg32.lib
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Build failed with exit code $LASTEXITCODE" -ForegroundColor Red
        exit $LASTEXITCODE
    }
    Write-Host "Build succeeded: $PSScriptRoot\HotKeyManager.exe" -ForegroundColor Green
}
finally {
    Pop-Location
}
