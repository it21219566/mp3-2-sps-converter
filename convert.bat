@echo off
setlocal
cd /d "%~dp0"

set "UPLOAD_DIR=uploads"
set "OUTPUT_DIR=converted"

echo ==========================================
echo   NFS Hot Pursuit Remastered Music Converter
echo ==========================================
echo.

if not exist "sx.exe" (
    echo ERROR: sx.exe was not found in this folder.
    pause
    exit /b 1
)

if not exist "%UPLOAD_DIR%" (
    mkdir "%UPLOAD_DIR%"
)

if not exist "%OUTPUT_DIR%" (
    mkdir "%OUTPUT_DIR%"
)

set "count=0"
set "success=0"
set "failed=0"

for %%i in ("%UPLOAD_DIR%\*.mp3") do (
    set /a count+=1
)

if "%count%"=="0" (
    echo ERROR: No MP3 files found in the "%UPLOAD_DIR%" folder.
    echo Please place your .mp3 files inside "%~dp0%UPLOAD_DIR%" and run again.
    pause
    exit /b 1
)

echo Found %count% MP3 file(s) in "%UPLOAD_DIR%".
echo Output folder: "%OUTPUT_DIR%"
echo.

for %%i in ("%UPLOAD_DIR%\*.mp3") do (
    echo Converting: %%~nxi
    sx.exe -sndplayer -fileformatversion1 -ealayer3_int -vbr100 "%%i" -="%OUTPUT_DIR%\%%~ni"

    if errorlevel 1 (
        echo FAILED: %%~nxi
        set /a failed+=1
    ) else (
        if exist "%OUTPUT_DIR%\%%~ni.sph" del /q "%OUTPUT_DIR%\%%~ni.sph"
        echo Completed: %OUTPUT_DIR%\%%~ni.sps
        set /a success+=1
    )

    echo.
)

echo ==========================================
echo Conversion process finished.
echo   Total:     %count%
echo   Succeeded: %success%
echo   Failed:    %failed%
echo   Saved to:  %~dp0%OUTPUT_DIR%
echo ==========================================
echo.
pause
