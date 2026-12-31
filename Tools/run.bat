@echo off

for /f "tokens=*" %%d in ('dir "_Patched\" /a:d /b') do (
    TwMapConverter.exe export "_Patched\%%d" _Patched\source.json
    copy _Patched\source.json _Patched\result.json > nul
    cmd /c "powershell -NoProfile -ExecutionPolicy Bypass -File patch.ps1 _Patched\result.json _Patched\replaces.txt"
    TwMapConverter.exe import "_Patched\%%d" _Patched\result.json
	)
pause