```bat
@echo off
title JXE GLORY OB56 - GitHub Upload
color 0A

cd /d "C:\Users\Admin\Downloads\JXE_GLORY_OB56"

echo Initializing Git...
git init

echo Adding files...
git add .

echo Creating commit...
git commit -m "Initial upload"

echo Setting branch...
git branch -M main

echo.
set /p USERNAME=Enter your GitHub username:
set /p REPO=Enter your GitHub repository name:

git remote remove origin 2>nul
git remote add origin https://github.com/%USERNAME%/%REPO%.git

echo Uploading to GitHub...
git push -u origin main

echo.
echo Upload process finished.
pause
```