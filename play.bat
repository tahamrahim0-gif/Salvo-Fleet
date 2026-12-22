@echo off
cd /d "%~dp0"
g++ -std=c++17 -O2 BattleShip.cpp -o SalvoFleet.exe
if not errorlevel 1 SalvoFleet.exe
pause
