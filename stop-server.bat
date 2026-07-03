@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo   FitBite 서버 종료
echo ========================================
echo.

set KILLED=0

for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000 " ^| findstr "LISTENING"') do (
    echo 3000 포트 프로세스 종료 PID: %%a
    taskkill /F /PID %%a >nul 2>&1
    set KILLED=1
)

for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3001 " ^| findstr "LISTENING"') do (
    echo 3001 포트 프로세스 종료 PID: %%a
    taskkill /F /PID %%a >nul 2>&1
    set KILLED=1
)

taskkill /F /FI "WINDOWTITLE eq FitBite Server*" >nul 2>&1

if %KILLED%==0 (
    echo 실행 중인 서버가 없습니다.
) else (
    echo 서버가 종료되었습니다.
)

echo.
pause
