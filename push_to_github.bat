@echo off
chcp 65001 >nul
echo ============================================
echo  Publish Find Estimate FES Help ke GitHub
echo ============================================
echo.
set /p REPO_URL="Masukkan URL repo GitHub kosong (contoh: https://github.com/username/fes-docs.git): "
if "%REPO_URL%"=="" (
  echo URL repo tidak boleh kosong.
  pause
  exit /b 1
)

if not exist ".git" (
  git init
  git branch -M main
)
git add .
git commit -m "docs: update Find Estimate FES help center"
git remote remove origin 2>nul
git remote add origin "%REPO_URL%"
git push -u origin main
echo.
echo Selesai! Selanjutnya aktifkan GitHub Pages di:
echo   Settings -> Pages -> Branch: main / (root) -> Save
echo.
pause
