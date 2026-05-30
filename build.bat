@echo off
REM Drasken Dashboard - Build APK Script (Windows)
REM Run this file to build the APK for production

setlocal enabledelayedexpansion

cls
echo.
echo ========================================
echo   Drasken Dashboard - Build Script
echo ========================================
echo.

REM Get dependencies
echo [1/4] Getting dependencies...
call flutter pub get
if errorlevel 1 (
    echo Error: Failed to get dependencies
    pause
    exit /b 1
)
echo [OK] Dependencies fetched
echo.

REM Clean project
echo [2/4] Cleaning project...
call flutter clean
if errorlevel 1 (
    echo Error: Failed to clean project
    pause
    exit /b 1
)
echo [OK] Project cleaned
echo.

REM Show menu
echo [3/4] Select build option:
echo.
echo   1. Build APK (Debug)
echo   2. Build APK (Release)
echo   3. Build App Bundle (Google Play)
echo   4. Build Multiple APKs (Split by ABI)
echo   5. Build All ^(Debug + Release^)
echo.
set /p choice="Enter option (1-5): "

REM Process choice
if "%choice%"=="1" goto build_debug
if "%choice%"=="2" goto build_release
if "%choice%"=="3" goto build_bundle
if "%choice%"=="4" goto build_split
if "%choice%"=="5" goto build_all
goto invalid

:build_debug
echo.
echo [4/4] Building APK (Debug)...
call flutter build apk --debug
if errorlevel 1 (
    echo Error: Failed to build APK
    pause
    exit /b 1
)
echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo Output: build\app\outputs\flutter-apk\app-debug.apk
echo.
pause
exit /b 0

:build_release
echo.
echo [4/4] Building APK (Release)...
call flutter build apk --release
if errorlevel 1 (
    echo Error: Failed to build APK
    pause
    exit /b 1
)
echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo Output: build\app\outputs\flutter-apk\app-release.apk
echo.
pause
exit /b 0

:build_bundle
echo.
echo [4/4] Building App Bundle (Release)...
call flutter build appbundle --release
if errorlevel 1 (
    echo Error: Failed to build app bundle
    pause
    exit /b 1
)
echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo Output: build\app\outputs\bundle\release\app-release.aab
echo.
pause
exit /b 0

:build_split
echo.
echo [4/4] Building multiple APKs (Split by ABI)...
call flutter build apk --release --split-per-abi
if errorlevel 1 (
    echo Error: Failed to build APKs
    pause
    exit /b 1
)
echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo Outputs:
echo   - build\app\outputs\flutter-apk\app-armeabi-v7a-release.apk
echo   - build\app\outputs\flutter-apk\app-arm64-v8a-release.apk
echo   - build\app\outputs\flutter-apk\app-x86_64-release.apk
echo.
pause
exit /b 0

:build_all
echo.
echo [4/4] Building APK (Debug)...
call flutter build apk --debug
if errorlevel 1 (
    echo Error: Failed to build debug APK
    pause
    exit /b 1
)
echo [OK] Debug APK built
echo.
echo Building APK (Release)...
call flutter build apk --release
if errorlevel 1 (
    echo Error: Failed to build release APK
    pause
    exit /b 1
)
echo [OK] Release APK built
echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo Outputs:
echo   - build\app\outputs\flutter-apk\app-debug.apk
echo   - build\app\outputs\flutter-apk\app-release.apk
echo.
pause
exit /b 0

:invalid
echo.
echo Invalid option!
echo.
pause
exit /b 1
