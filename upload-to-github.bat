@echo off
REM QA Testing System - Automated GitHub Upload Script (Windows)
REM This script automates the GitHub repository setup and upload process

echo ==========================================
echo QA Testing System - GitHub Upload
echo ==========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git is not installed
    echo Please install Git first: https://git-scm.com/downloads
    pause
    exit /b 1
)

echo [OK] Git is installed
echo.

REM Get user information
set /p GITHUB_USER="GitHub Username: "
set /p REPO_NAME="Repository Name (e.g., qa-testing-system): "
set /p REPO_VISIBILITY="Make repository Public or Private? (public/private): "

echo.
echo ==========================================
echo Configuration:
echo ==========================================
echo Username: %GITHUB_USER%
echo Repository: %REPO_NAME%
echo Visibility: %REPO_VISIBILITY%
echo.
set /p CONFIRM="Is this correct? (y/n): "

if /i not "%CONFIRM%"=="y" (
    echo Aborted.
    pause
    exit /b 1
)

echo.
echo ==========================================
echo Step 1: Creating Repository on GitHub
echo ==========================================
echo.
echo Please follow these steps:
echo 1. Go to: https://github.com/new
echo 2. Repository name: %REPO_NAME%
echo 3. Description: Professional QA/QC Testing Management System
echo 4. Select: %REPO_VISIBILITY%
echo 5. Do NOT check 'Add a README file'
echo 6. Do NOT add .gitignore
echo 7. License: Choose 'MIT License'
echo 8. Click 'Create repository'
echo.
echo Opening GitHub in your browser...
start https://github.com/new
echo.
pause

echo.
echo ==========================================
echo Step 2: Initializing Local Repository
echo ==========================================
echo.

REM Check if github-package directory exists
if not exist "github-package" (
    echo [ERROR] github-package directory not found
    echo Please make sure the github-package folder is in the current directory
    pause
    exit /b 1
)

cd github-package

REM Initialize git repository
git init
if errorlevel 1 (
    echo [ERROR] Failed to initialize git repository
    pause
    exit /b 1
)
echo [OK] Git repository initialized

REM Add all files
git add .
if errorlevel 1 (
    echo [ERROR] Failed to stage files
    pause
    exit /b 1
)
echo [OK] Files staged

REM Commit
git commit -m "Initial commit: QA Testing System v2.0 - Complete with full traceability"
if errorlevel 1 (
    echo [ERROR] Failed to create commit
    pause
    exit /b 1
)
echo [OK] Initial commit created

REM Rename branch to main
git branch -M main
echo [OK] Branch renamed to main

REM Add remote
set REMOTE_URL=https://github.com/%GITHUB_USER%/%REPO_NAME%.git
git remote add origin %REMOTE_URL%
if errorlevel 1 (
    echo [ERROR] Failed to add remote repository
    pause
    exit /b 1
)
echo [OK] Remote repository added

echo.
echo ==========================================
echo Step 3: Pushing to GitHub
echo ==========================================
echo.
echo You will be prompted for your GitHub credentials.
echo Note: GitHub now requires a Personal Access Token instead of password
echo.
echo If you don't have a token:
echo 1. Go to: https://github.com/settings/tokens
echo 2. Click 'Generate new token (classic)'
echo 3. Give it a name: 'QA Testing System Upload'
echo 4. Select scopes: 'repo' (full control of private repositories)
echo 5. Click 'Generate token'
echo 6. Copy the token (you won't see it again!)
echo 7. Use the token as your password when prompted below
echo.
echo Opening token settings in browser...
start https://github.com/settings/tokens
echo.
pause

REM Push to GitHub
git push -u origin main
if errorlevel 1 (
    echo.
    echo ==========================================
    echo [WARNING] Push Failed
    echo ==========================================
    echo.
    echo Common issues:
    echo 1. Authentication failed - Use Personal Access Token as password
    echo 2. Repository doesn't exist - Make sure you created it on GitHub
    echo 3. Repository not empty - Create repository WITHOUT README/license initially
    echo.
    echo Try again or upload manually following GITHUB_UPLOAD_INSTRUCTIONS.md
    pause
    exit /b 1
)

echo.
echo ==========================================
echo [SUCCESS] Repository Uploaded!
echo ==========================================
echo.
echo Your repository is live at:
echo https://github.com/%GITHUB_USER%/%REPO_NAME%
echo.
echo ==========================================
echo Next Steps: Enable GitHub Pages
echo ==========================================
echo.
echo 1. Go to: https://github.com/%GITHUB_USER%/%REPO_NAME%/settings/pages
echo 2. Under 'Build and deployment':
echo    - Source: Deploy from a branch
echo    - Branch: main
echo    - Folder: / (root)
echo 3. Click 'Save'
echo 4. Wait 2-3 minutes
echo 5. Your site will be live at:
echo    https://%GITHUB_USER%.github.io/%REPO_NAME%
echo.
echo Opening GitHub Pages settings...
start https://github.com/%GITHUB_USER%/%REPO_NAME%/settings/pages
echo.
echo [SUCCESS] All Done! Your QA Testing System is on GitHub!
echo.
pause
