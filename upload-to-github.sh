#!/bin/bash

# QA Testing System - Automated GitHub Upload Script
# This script automates the GitHub repository setup and upload process

echo "=========================================="
echo "QA Testing System - GitHub Upload"
echo "=========================================="
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}Error: Git is not installed${NC}"
    echo "Please install Git first: https://git-scm.com/downloads"
    exit 1
fi

echo -e "${GREEN}✓ Git is installed${NC}"
echo ""

# Get user information
echo "Please enter your GitHub information:"
echo ""
read -p "GitHub Username: " GITHUB_USER
read -p "Repository Name (e.g., qa-testing-system): " REPO_NAME
read -p "Make repository Public or Private? (public/private): " REPO_VISIBILITY

echo ""
echo "=========================================="
echo "Configuration:"
echo "=========================================="
echo "Username: $GITHUB_USER"
echo "Repository: $REPO_NAME"
echo "Visibility: $REPO_VISIBILITY"
echo ""
read -p "Is this correct? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ]; then
    echo "Aborted."
    exit 1
fi

echo ""
echo "=========================================="
echo "Step 1: Creating Repository on GitHub"
echo "=========================================="
echo ""
echo -e "${YELLOW}Please follow these steps:${NC}"
echo "1. Go to: https://github.com/new"
echo "2. Repository name: $REPO_NAME"
echo "3. Description: Professional QA/QC Testing Management System"
echo "4. Select: $REPO_VISIBILITY"
echo "5. Do NOT check 'Add a README file'"
echo "6. Do NOT add .gitignore"
echo "7. License: Choose 'MIT License'"
echo "8. Click 'Create repository'"
echo ""
read -p "Press ENTER after creating the repository on GitHub..."

echo ""
echo "=========================================="
echo "Step 2: Initializing Local Repository"
echo "=========================================="
echo ""

# Get the package directory
PACKAGE_DIR="github-package"

if [ ! -d "$PACKAGE_DIR" ]; then
    echo -e "${RED}Error: $PACKAGE_DIR directory not found${NC}"
    echo "Please make sure the github-package folder is in the current directory"
    exit 1
fi

cd "$PACKAGE_DIR"

# Initialize git repository
git init
echo -e "${GREEN}✓ Git repository initialized${NC}"

# Add all files
git add .
echo -e "${GREEN}✓ Files staged${NC}"

# Commit
git commit -m "Initial commit: QA Testing System v2.0 - Complete with full traceability"
echo -e "${GREEN}✓ Initial commit created${NC}"

# Rename branch to main
git branch -M main
echo -e "${GREEN}✓ Branch renamed to main${NC}"

# Add remote
REMOTE_URL="https://github.com/$GITHUB_USER/$REPO_NAME.git"
git remote add origin "$REMOTE_URL"
echo -e "${GREEN}✓ Remote repository added${NC}"

echo ""
echo "=========================================="
echo "Step 3: Pushing to GitHub"
echo "=========================================="
echo ""
echo "You will be prompted for your GitHub credentials."
echo "Note: GitHub now requires a Personal Access Token instead of password"
echo ""
echo -e "${YELLOW}If you don't have a token:${NC}"
echo "1. Go to: https://github.com/settings/tokens"
echo "2. Click 'Generate new token (classic)'"
echo "3. Give it a name: 'QA Testing System Upload'"
echo "4. Select scopes: 'repo' (full control of private repositories)"
echo "5. Click 'Generate token'"
echo "6. Copy the token (you won't see it again!)"
echo "7. Use the token as your password when prompted below"
echo ""
read -p "Press ENTER when ready to push..."

# Push to GitHub
if git push -u origin main; then
    echo ""
    echo -e "${GREEN}=========================================="
    echo "✓ SUCCESS! Repository Uploaded!"
    echo "==========================================${NC}"
    echo ""
    echo "Your repository is live at:"
    echo "https://github.com/$GITHUB_USER/$REPO_NAME"
    echo ""
    echo "=========================================="
    echo "Next Steps: Enable GitHub Pages"
    echo "=========================================="
    echo ""
    echo "1. Go to: https://github.com/$GITHUB_USER/$REPO_NAME/settings/pages"
    echo "2. Under 'Build and deployment':"
    echo "   - Source: Deploy from a branch"
    echo "   - Branch: main"
    echo "   - Folder: / (root)"
    echo "3. Click 'Save'"
    echo "4. Wait 2-3 minutes"
    echo "5. Your site will be live at:"
    echo "   https://$GITHUB_USER.github.io/$REPO_NAME"
    echo ""
    echo -e "${GREEN}🎉 All Done! Your QA Testing System is on GitHub!${NC}"
    echo ""
else
    echo ""
    echo -e "${RED}=========================================="
    echo "⚠️  Push Failed"
    echo "==========================================${NC}"
    echo ""
    echo "Common issues:"
    echo "1. Authentication failed - Use Personal Access Token as password"
    echo "2. Repository doesn't exist - Make sure you created it on GitHub"
    echo "3. Repository not empty - Create repository WITHOUT README/license initially"
    echo ""
    echo "Try again or upload manually following GITHUB_UPLOAD_INSTRUCTIONS.md"
    exit 1
fi
