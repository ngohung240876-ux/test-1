@echo off
REM Automated Code Review and Deploy Script
REM This batch file runs the PowerShell script for automated code review and deployment

echo.
echo ========================================
echo  Auto Review and Deploy Tool
echo ========================================
echo.

REM Check if PowerShell is available
pwsh --version >nul 2>&1
if %errorlevel% neq 0 (
    echo PowerShell Core not found. Trying Windows PowerShell...
    powershell -Command "& { if ($PSVersionTable.PSVersion.Major -lt 3) { Write-Host 'PowerShell version too old. Please install PowerShell 7+' -ForegroundColor Red; exit 1 } }"
    if %errorlevel% neq 0 (
        echo Error: PowerShell not available or version too old.
        echo Please install PowerShell 7+ from https://github.com/PowerShell/PowerShell
        pause
        exit /b 1
    )
    set PS_CMD=powershell
) else (
    set PS_CMD=pwsh
)

echo Using %PS_CMD% to execute the script...
echo.

REM Set execution policy temporarily for this session
%PS_CMD% -Command "Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process; & '%~dp0auto-review-and-deploy.ps1' %*"

if %errorlevel% neq 0 (
    echo.
    echo Script execution failed with error code %errorlevel%
    pause
    exit /b %errorlevel%
)

echo.
echo Script completed successfully!
pause