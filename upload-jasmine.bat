@echo off
REM QA Testing System - Upload to jasminesobhy-eng/QAQC-TESTING-JASMINE
REM Custom script for Jasmine's repository

echo ==========================================
echo QA Testing System Upload
echo Repository: jasminesobhy-eng/QAQC-TESTING-JASMINE
echo ==========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git is not installed
    echo.
    echo Please install Git first:
    echo https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo [OK] Git is installed
echo.

REM Configuration
set GITHUB_USER=jasminesobhy-eng
set REPO_NAME=QAQC-TESTING-JASMINE
set REMOTE_URL=https://github.com/%GITHUB_USER%/%REPO_NAME%.git

echo ==========================================
echo Repository Configuration
echo ==========================================
echo GitHub User: %GITHUB_USER%
echo Repository: %REPO_NAME%
echo Remote URL: %REMOTE_URL%
echo.

REM Check if we're in the right directory
if not exist "index.html" (
    echo [ERROR] index.html not found
    echo.
    echo Please run this script from the github-package directory
    echo Example: cd github-package ^& upload-jasmine.bat
    pause
    exit /b 1
)

echo [OK] Files found
echo.

REM Check if repository already exists
if exist ".git" (
    echo [WARNING] Git repository already initialized
    echo.
    set /p UPDATE="Do you want to update the existing repository? (y/n): "
    
    if /i not "%UPDATE%"=="y" (
        echo Cancelled.
        pause
        exit /b 0
    )
    
    echo.
    echo ==========================================
    echo Updating Existing Repository
    echo ==========================================
    echo.
    
    REM Pull latest changes
    echo Pulling latest changes...
    git pull origin main
    
    REM Stage all changes
    echo Staging changes...
    git add .
    
    REM Check if there are changes
    git diff --staged --quiet
    if not errorlevel 1 (
        echo [WARNING] No changes to commit
        pause
        exit /b 0
    )
    
    REM Commit
    echo Committing changes...
    git commit -m "Update: QA Testing System - %date% %time%"
    
    REM Push
    echo Pushing to GitHub...
    echo.
    echo Please enter your GitHub credentials:
    echo Username: %GITHUB_USER%
    echo Password: Use your Personal Access Token (not your password!)
    echo.
    
    git push origin main
    
    if not errorlevel 1 (
        echo.
        echo ==========================================
        echo [SUCCESS] UPDATE SUCCESSFUL!
        echo ==========================================
        echo.
        echo Repository updated at:
        echo https://github.com/%GITHUB_USER%/%REPO_NAME%
        echo.
        echo Live site:
        echo https://%GITHUB_USER%.github.io/%REPO_NAME%
        echo.
        echo [SUCCESS] All Done!
        echo.
        pause
    ) else (
        echo.
        echo [ERROR] Push failed
        echo.
        echo Common issues:
        echo 1. Use Personal Access Token as password (not your GitHub password)
        echo 2. Token needs 'repo' permissions
        echo.
        echo Get token at: https://github.com/settings/tokens
        pause
        exit /b 1
    )
    
) else (
    echo ==========================================
    echo First Time Setup
    echo ==========================================
    echo.
    
    REM Initialize git
    echo Initializing Git repository...
    git init
    echo [OK] Git initialized
    
    REM Add all files
    echo Staging all files...
    git add .
    echo [OK] Files staged
    
    REM Initial commit
    echo Creating initial commit...
    git commit -m "Initial commit: QA/QC Testing System v2.0 - Complete with full traceability"
    echo [OK] Committed
    
    REM Set main branch
    echo Setting main branch...
    git branch -M main
    echo [OK] Branch set
    
    REM Add remote
    echo Adding remote repository...
    git remote add origin %REMOTE_URL%
    echo [OK] Remote added
    
    REM Push
    echo.
    echo ==========================================
    echo Pushing to GitHub
    echo ==========================================
    echo.
    echo [IMPORTANT] GitHub Authentication
    echo.
    echo You will need a Personal Access Token (not your password!)
    echo.
    echo If you don't have one:
    echo 1. Go to: https://github.com/settings/tokens
    echo 2. Click 'Generate new token (classic)'
    echo 3. Name: 'QA Testing System Upload'
    echo 4. Select scope: repo (check the box)
    echo 5. Click 'Generate token'
    echo 6. COPY the token (you won't see it again!)
    echo.
    echo When prompted:
    echo   Username: %GITHUB_USER%
    echo   Password: [paste your token]
    echo.
    echo Opening token settings...
    start https://github.com/settings/tokens
    echo.
    pause
    
    git push -u origin main
    
    if not errorlevel 1 (
        echo.
        echo ==========================================
        echo [SUCCESS] UPLOAD SUCCESSFUL!
        echo ==========================================
        echo.
        echo Repository created at:
        echo https://github.com/%GITHUB_USER%/%REPO_NAME%
        echo.
        echo ==========================================
        echo Next Step: Enable GitHub Pages
        echo ==========================================
        echo.
        echo 1. Go to: https://github.com/%GITHUB_USER%/%REPO_NAME%/settings/pages
        echo 2. Under 'Build and deployment':
        echo    - Source: Deploy from a branch
        echo    - Branch: main
        echo    - Folder: / (root)
        echo 3. Click 'Save'
        echo 4. Wait 2-3 minutes
        echo.
        echo Your site will be live at:
        echo https://%GITHUB_USER%.github.io/%REPO_NAME%
        echo.
        echo Opening GitHub Pages settings...
        start https://github.com/%GITHUB_USER%/%REPO_NAME%/settings/pages
        echo.
        echo [SUCCESS] All Done!
        echo.
        pause
    ) else (
        echo.
        echo ==========================================
        echo [ERROR] Push Failed
        echo ==========================================
        echo.
        echo Common issues:
        echo 1. Wrong credentials - Use Personal Access Token as password
        echo 2. Token doesn't have 'repo' permission
        echo 3. Repository doesn't exist on GitHub
        echo.
        echo Get token at:
        echo https://github.com/settings/tokens
        pause
        exit /b 1
    )
)
