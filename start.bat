@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo   FitBite 개발 서버 시작
echo ========================================
echo.

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [오류] Node.js가 설치되어 있지 않습니다.
    echo https://nodejs.org 에서 LTS 버전을 설치한 뒤 다시 실행하세요.
    pause
    exit /b 1
)

echo Node 버전:
node -v
echo.

if not exist "node_modules\" (
    echo 패키지 설치 중... (최초 1회, 1~2분 소요)
    call npm install
    if %errorlevel% neq 0 (
        echo [오류] npm install 실패
        pause
        exit /b 1
    )
    echo.
)

set PORT=3000
netstat -ano | findstr ":3000 " | findstr "LISTENING" >nul
if %errorlevel%==0 (
    echo [안내] 3000 포트가 이미 사용 중입니다. 3001 포트로 시작합니다.
    set PORT=3001
)

echo 서버 시작 중...
echo 브라우저에서 아래 주소를 열어주세요:
echo   http://localhost:%PORT%
echo.
echo 종료하려면 이 창에서 Ctrl+C 를 누르세요.
echo (Cursor를 꺼도 실행 유지: start-background.bat 사용)
echo ========================================
echo.

if "%PORT%"=="3001" (
    call npm run dev:alt
) else (
    call npm run dev
)

if %errorlevel% neq 0 (
    echo.
    echo [오류] 서버 시작 실패
    echo - OneDrive 동기화 중이면 잠시 후 다시 시도하세요.
    echo - 터미널에서 npm install 후 npm run dev 를 실행해 보세요.
    pause
)
