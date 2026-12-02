@echo off
title WACRM Server
cd /d "%~dp0"
set NODE_OPTIONS=--max-old-space-size=4096
if not exist ".next\BUILD_ID" (
    echo Building WACRM for fast low-memory mode...
    call npm run build
)
echo Starting WACRM at http://localhost:3000 ...
call npm start
pause
