@echo off
shutdown.exe /h
if errorlevel 1 (
    echo Hazirda bekletme baslatilamadi.
    pause
)
