@echo off
setlocal

:: Ruta al escritorio del usuario
set "ESCRITORIO=%USERPROFILE%\Desktop"

:: Nombre del archivo de salida con fecha y hora
set "FECHA=%DATE:/=-%"
set "HORA=%TIME::=-%"
set "HORA=%HORA: =0%"
set "ARCHIVO=grabacion_%FECHA%_%HORA%.mp4"

:: Comando FFmpeg para grabar 60 segundos de pantalla
ffmpeg -f gdigrab -framerate 30 -i desktop -t 60 -c:v libx264 -preset ultrafast "%ESCRITORIO%\%ARCHIVO%"

endlocal
pause
