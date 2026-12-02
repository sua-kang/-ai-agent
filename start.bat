@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
    echo Node.js 18 or newer is required.
    echo Download: https://nodejs.org/
    pause
    exit /b 1
)
if not exist .env (
    copy .env.example .env >nul
    echo Created .env file. Enter your API key and workspace slug, then run again.
    notepad .env
    pause
    exit /b 0
)
node server.js
pause
