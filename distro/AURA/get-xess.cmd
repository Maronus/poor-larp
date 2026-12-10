@echo off
rem EN: downloads Intel XeSS frame generation DLLs (XeSS SDK 3.0.2) from github.com/intel/xess into bin\xess.
rem PT: baixa as DLLs do XeSS FG da Intel (XeSS SDK 3.0.2) do github.com/intel/xess para bin\xess.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0bin\get-xess.ps1"
pause
