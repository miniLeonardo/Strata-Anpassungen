@echo off
rem Leos Strata-Anpassungen. Doppelklick = Menue (Strata einrichten, Anpassungen, Einstellungen, Modell, Diagnose, Entfernen).
rem Ohne Menue: Leos-Strata-Anpassungen.cmd anpassen ^| einrichten -Automatisch [-Modell heretic^|keins] ^| einstellungen ^| modell ^| diagnose ^| entfernen
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Leos-Strata-Anpassungen.ps1" %* -OhnePause
echo.
pause
