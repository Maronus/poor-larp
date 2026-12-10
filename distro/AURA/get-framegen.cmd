@echo off
rem EN: downloads the frame generation files into bin\xess (SHA-256 checked). aura.cmd also does it on its first start.
rem PT: baixa os arquivos de geracao de frames para bin\xess (conferidos por SHA-256). O aura.cmd tambem faz isso na primeira abertura.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0bin\get-xess.ps1"
pause
