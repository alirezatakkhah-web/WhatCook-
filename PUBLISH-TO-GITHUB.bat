@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo   WhatCook AI - Publish to GitHub
echo ==========================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo ERROR: Git is not installed or not in PATH.
  echo Install Git for Windows from https://git-scm.com/download/win
  pause
  exit /b 1
)

if not exist ".git" (
  git init
  if errorlevel 1 goto :fail
)

git add .
if errorlevel 1 goto :fail

git diff --cached --quiet
if not errorlevel 1 (
  echo No new changes to commit.
) else (
  git commit -m "Publish WhatCook AI"
  if errorlevel 1 (
    echo.
    echo Commit failed. If Git asks for your identity, run:
    echo   git config --global user.name "Your Name"
    echo   git config --global user.email "you@example.com"
    echo Then run this file again.
    goto :fail
  )
)

git branch -M main
if errorlevel 1 goto :fail

git remote get-url origin >nul 2>nul
if errorlevel 1 (
  git remote add origin https://github.com/alirezatakkhah-web/WhatCook-.git
) else (
  git remote set-url origin https://github.com/alirezatakkhah-web/WhatCook-.git
)
if errorlevel 1 goto :fail

echo.
echo Pushing files to GitHub...
git push -u origin main
if errorlevel 1 goto :fail

echo.
echo SUCCESS: WhatCook AI was pushed to GitHub.
echo Repository: https://github.com/alirezatakkhah-web/WhatCook-
echo.
pause
exit /b 0

:fail
echo.
echo Something went wrong. Read the error above, fix it, and run this file again.
pause
exit /b 1
