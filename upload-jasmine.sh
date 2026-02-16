#!/bin/bash

# QA Testing System - Upload to jasminesobhy-eng/QAQC-TESTING-JASMINE
# Custom script for Jasmine's repository

echo "=========================================="
echo "QA Testing System Upload"
echo "Repository: jasminesobhy-eng/QAQC-TESTING-JASMINE"
echo "=========================================="
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ Git is not installed${NC}"
    echo ""
    echo "Please install Git first:"
    echo "Windows: https://git-scm.com/download/win"
    echo "Mac: Type 'git' in terminal (auto-prompts install)"
    echo "Linux: sudo apt-get install git"
    exit 1
fi

echo -e "${GREEN}✅ Git is installed${NC}"
echo ""

# Configuration
GITHUB_USER="jasminesobhy-eng"
REPO_NAME="QAQC-TESTING-JASMINE"
REMOTE_URL="https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo "=========================================="
echo "Repository Configuration"
echo "=========================================="
echo "GitHub User: $GITHUB_USER"
echo "Repository: $REPO_NAME"
echo "Remote URL: $REMOTE_URL"
echo ""

# Check if we're in the right directory
if [ ! -f "index.html" ]; then
    echo -e "${RED}❌ Error: index.html not found${NC}"
    echo ""
    echo "Please run this script from the github-package directory"
    echo "Example: cd github-package && bash upload-jasmine.sh"
    exit 1
fi

echo -e "${GREEN}✅ Files found${NC}"
echo ""

# Check if repository already exists
if [ -d ".git" ]; then
    echo -e "${YELLOW}⚠️  Git repository already initialized${NC}"
    echo ""
    read -p "Do you want to update the existing repository? (y/n): " UPDATE
    
    if [ "$UPDATE" != "y" ]; then
        echo "Cancelled."
        exit 0
    fi
    
    echo ""
    echo "=========================================="
    echo "Updating Existing Repository"
    echo "=========================================="
    echo ""
    
    # Pull latest changes
    echo "📥 Pulling latest changes..."
    git pull origin main
    
    # Stage all changes
    echo "📝 Staging changes..."
    git add .
    
    # Check if there are changes
    if git diff --staged --quiet; then
        echo -e "${YELLOW}⚠️  No changes to commit${NC}"
        exit 0
    fi
    
    # Commit
    echo "💾 Committing changes..."
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    git commit -m "Update: QA Testing System - $TIMESTAMP"
    
    # Push
    echo "🚀 Pushing to GitHub..."
    echo ""
    echo -e "${YELLOW}Please enter your GitHub credentials:${NC}"
    echo "Username: $GITHUB_USER"
    echo "Password: Use your Personal Access Token (not your password!)"
    echo ""
    
    git push origin main
    
    if [ $? -eq 0 ]; then
        echo ""
        echo -e "${GREEN}=========================================="
        echo "✅ UPDATE SUCCESSFUL!"
        echo "==========================================${NC}"
        echo ""
        echo "Repository updated at:"
        echo "🔗 https://github.com/$GITHUB_USER/$REPO_NAME"
        echo ""
        echo "Live site:"
        echo "🌐 https://$GITHUB_USER.github.io/$REPO_NAME"
        echo ""
        echo -e "${GREEN}🎉 All Done!${NC}"
    else
        echo ""
        echo -e "${RED}❌ Push failed${NC}"
        echo ""
        echo "Common issues:"
        echo "1. Use Personal Access Token as password (not your GitHub password)"
        echo "2. Token needs 'repo' permissions"
        echo ""
        echo "Get token at: https://github.com/settings/tokens"
    fi
    
else
    echo "=========================================="
    echo "First Time Setup"
    echo "=========================================="
    echo ""
    
    # Initialize git
    echo "🔧 Initializing Git repository..."
    git init
    echo -e "${GREEN}✅ Git initialized${NC}"
    
    # Add all files
    echo "📝 Staging all files..."
    git add .
    echo -e "${GREEN}✅ Files staged${NC}"
    
    # Initial commit
    echo "💾 Creating initial commit..."
    git commit -m "Initial commit: QA/QC Testing System v2.0 - Complete with full traceability"
    echo -e "${GREEN}✅ Committed${NC}"
    
    # Set main branch
    echo "🌿 Setting main branch..."
    git branch -M main
    echo -e "${GREEN}✅ Branch set${NC}"
    
    # Add remote
    echo "🔗 Adding remote repository..."
    git remote add origin "$REMOTE_URL"
    echo -e "${GREEN}✅ Remote added${NC}"
    
    # Push
    echo ""
    echo "=========================================="
    echo "Pushing to GitHub"
    echo "=========================================="
    echo ""
    echo -e "${YELLOW}⚠️  IMPORTANT: GitHub Authentication${NC}"
    echo ""
    echo "You will need a Personal Access Token (not your password!)"
    echo ""
    echo "If you don't have one:"
    echo "1. Go to: https://github.com/settings/tokens"
    echo "2. Click 'Generate new token (classic)'"
    echo "3. Name: 'QA Testing System Upload'"
    echo "4. Select scope: ✅ repo"
    echo "5. Click 'Generate token'"
    echo "6. COPY the token (you won't see it again!)"
    echo ""
    echo "When prompted:"
    echo "  Username: $GITHUB_USER"
    echo "  Password: [paste your token]"
    echo ""
    read -p "Press ENTER when ready to push..."
    
    git push -u origin main
    
    if [ $? -eq 0 ]; then
        echo ""
        echo -e "${GREEN}=========================================="
        echo "✅ UPLOAD SUCCESSFUL!"
        echo "==========================================${NC}"
        echo ""
        echo "✅ Repository created at:"
        echo "🔗 https://github.com/$GITHUB_USER/$REPO_NAME"
        echo ""
        echo "=========================================="
        echo "Next Step: Enable GitHub Pages"
        echo "=========================================="
        echo ""
        echo "1. Go to: https://github.com/$GITHUB_USER/$REPO_NAME/settings/pages"
        echo "2. Under 'Build and deployment':"
        echo "   - Source: Deploy from a branch"
        echo "   - Branch: main"
        echo "   - Folder: / (root)"
        echo "3. Click 'Save'"
        echo "4. Wait 2-3 minutes"
        echo ""
        echo "Your site will be live at:"
        echo "🌐 https://$GITHUB_USER.github.io/$REPO_NAME"
        echo ""
        echo -e "${GREEN}🎉 All Done!${NC}"
        echo ""
    else
        echo ""
        echo -e "${RED}=========================================="
        echo "❌ Push Failed"
        echo "==========================================${NC}"
        echo ""
        echo "Common issues:"
        echo "1. Wrong credentials - Use Personal Access Token as password"
        echo "2. Token doesn't have 'repo' permission"
        echo "3. Repository doesn't exist on GitHub"
        echo ""
        echo "Get token at:"
        echo "https://github.com/settings/tokens"
        exit 1
    fi
fi
