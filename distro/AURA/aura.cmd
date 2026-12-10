@echo off
rem AURA AMD (EXPERIMENTAL) - Radeon RX 6000 ou mais nova
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0bin\launch-aura.ps1" -SeriesS %*
pause
