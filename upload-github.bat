@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo   FitBite - GitHub 업로드 도우미
echo ========================================
echo.

where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [오류] Git이 설치되어 있지 않습니다.
    echo https://git-scm.com/download/win 에서 설치 후 다시 실행하세요.
    pause
    exit /b 1
)

if not exist ".git\" (
    echo Git 저장소 초기화 중...
    git init
)

echo.
echo [1단계] GitHub에서 저장소를 먼저 만드셨나요?
echo   - github.com ^> + ^> New repository
echo   - 이름 입력 후 Create repository
echo   - README 추가는 체크하지 마세요
echo.
echo [2단계] 아래에 GitHub 저장소 주소를 붙여넣으세요.
echo   예: https://github.com/내아이디/fitbite.git
echo.
set /p REPO_URL="저장소 주소: "

if "%REPO_URL%"=="" (
    echo [오류] 주소를 입력해 주세요.
    pause
    exit /b 1
)

echo.
echo 파일 추가 중...
git add .

echo.
echo 커밋 생성 중...
git commit -m "FitBite 칼로리·운동 추천 웹앱 초기 버전"
if %errorlevel% neq 0 (
    echo [안내] 이미 커밋된 상태이거나 변경사항이 없을 수 있습니다.
)

git branch -M main
git remote remove origin 2>nul
git remote add origin %REPO_URL%

echo.
echo GitHub에 업로드 중...
echo (처음이면 GitHub 로그인 창이 뜰 수 있습니다)
git push -u origin main

if %errorlevel%==0 (
    echo.
    echo ========================================
    echo   업로드 완료!
    echo   %REPO_URL%
    echo ========================================
) else (
    echo.
    echo [오류] 업로드 실패
    echo.
    echo 자주 나는 원인:
    echo  1. GitHub 저장소 주소가 틀림
    echo  2. GitHub 로그인 안 됨
    echo  3. 저장소 이름/권한 문제
    echo.
    echo 로그인: git config --global user.name "이름"
    echo         git config --global user.email "이메일"
)

echo.
pause
