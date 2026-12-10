@echo off
rem LARP soft RT para GTX 1660 (modo A + MISS)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0bin\launch-softrt.ps1" -SeriesS %*
pause
