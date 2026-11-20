@echo off
title Push AI Roadmap Tracker to GitHub
echo ========================================================
echo    Pushing AI Roadmap Tracker to GitHub
echo ========================================================
echo.
set "PATH=%LOCALAPPDATA%\MinGit\cmd;%PATH%"

git remote get-url origin >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Please enter your GitHub Username (e.g. your-github-name):
    set /p GH_USER="GitHub Username: "
    git remote add origin https://github.com/%GH_USER%/roadmap-application.git
    echo.
    echo Remote added: https://github.com/%GH_USER%/roadmap-application.git
)

echo.
echo Pushing to GitHub (main branch)...
echo (Note: When prompted for password, use your GitHub Personal Access Token)
echo.
git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================================
    echo   SUCCESS! Your application has been pushed to GitHub!
    echo ========================================================
) else (
    echo.
    echo Push encountered an error. Please check your credentials or repo URL.
)
echo.
pause
