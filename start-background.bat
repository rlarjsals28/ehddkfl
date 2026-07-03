@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo   FitBite 백그라운드 서버 시작
echo   (Cursor를 꺼도 계속 실행됩니다)
echo ========================================
echo.

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [오류] Node.js가 설치되어 있지 않습니다.
    pause
    exit /b 1
)

if not exist "node_modules\" (
    echo 패키지 설치 중...
    call npm install
    if %errorlevel% neq 0 (
        echo [오류] npm install 실패
        pause
        exit /b 1
    )
)

set PORT=3000
set DEV_CMD=npm run dev

netstat -ano | findstr ":3000 " | findstr "LISTENING" >nul
if %errorlevel%==0 (
    netstat -ano | findstr ":3001 " | findstr "LISTENING" >nul
    if %errorlevel%==0 (
        echo [오류] 3000, 3001 포트 모두 사용 중입니다.
        echo stop-server.bat 으로 기존 서버를 종료한 뒤 다시 실행하세요.
        pause
        exit /b 1
    )
    echo [안내] 3000 포트 사용 중 - 3001 포트로 시작합니다.
    set PORT=3001
    set DEV_CMD=npm run dev:alt
)

echo 서버를 별도 창에서 시작합니다...
echo   http://localhost:%PORT%
echo.
echo - Cursor/VS Code를 닫아도 서버는 계속 실행됩니다.
echo - 서버 창: "FitBite Server" (최소화 가능)
echo - 종료 방법: stop-server.bat 실행 또는 서버 창에서 Ctrl+C
echo.

start "FitBite Server" cmd /k "cd /d "%~dp0" && %DEV_CMD%"

timeout /t 3 /nobreak >nul

netstat -ano | findstr ":%PORT% " | findstr "LISTENING" >nul
if %errorlevel%==0 (
    echo [완료] 서버가 실행 중입니다!
    echo 브라우저: http://localhost:%PORT%
) else (
    echo [안내] 서버 시작 중... 잠시 후 FitBite Server 창을 확인하세요.
)

echo.
pause
