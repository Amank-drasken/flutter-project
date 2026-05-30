@echo off
REM Drasken Dashboard - Quick Run Script (Windows)
REM Run this file to quickly get and run the app

setlocal enabledelayedexpansion

cls
echo.
echo ===================================
echo   Drasken Dashboard - Run Script
echo ===================================
echo.

REM Get dependencies
echo [1/3] Getting dependencies...
call flutter pub get
if errorlevel 1 (
    echo Error: Failed to get dependencies
    pause
    exit /b 1
)
echo [OK] Dependencies fetched
echo.

REM Clean project
echo [2/3] Cleaning project...
call flutter clean
if errorlevel 1 (
    echo Error: Failed to clean project
    pause
    exit /b 1
)
echo [OK] Project cleaned
echo.

REM Run app
echo [3/3] Running app...
echo.
call flutter run
if errorlevel 1 (
    echo Error: Failed to run app
    pause
    exit /b 1
)

echo.
echo ===================================
echo   App started successfully!
echo ===================================
echo.
pause
