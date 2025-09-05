#!/bin/bash

# Levix Update Script
# Safely updates Levix with latest VS Code OSS changes

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🔄 Levix Update Script${NC}"
echo "This script will update Levix with the latest VS Code OSS changes"
echo ""

# Check if we're in a git repository
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo -e "${RED}❌ Error: Not in a git repository${NC}"
    exit 1
fi

# Check if upstream remote exists
if ! git remote | grep -q "upstream"; then
    echo -e "${YELLOW}⚠️ Adding upstream remote...${NC}"
    git remote add upstream https://github.com/microsoft/vscode.git
    echo -e "${GREEN}✅ Added upstream remote${NC}"
fi

# Create backup branch
BACKUP_BRANCH="backup-$(date +%Y%m%d-%H%M%S)"
echo -e "${YELLOW}📦 Creating backup branch: ${BACKUP_BRANCH}${NC}"
git checkout -b "$BACKUP_BRANCH"
git checkout main

# Fetch latest changes from upstream
echo -e "${YELLOW}📥 Fetching latest VS Code changes...${NC}"
git fetch upstream

# Check if there are updates
if git merge-base --is-ancestor HEAD upstream/main; then
    echo -e "${GREEN}✅ Levix is already up to date with VS Code OSS${NC}"
    git branch -D "$BACKUP_BRANCH"
    exit 0
fi

# Show what's new
echo -e "${BLUE}📋 New changes in VS Code OSS:${NC}"
git log --oneline --graph HEAD..upstream/main | head -20

echo ""
echo -e "${YELLOW}🤔 Do you want to proceed with the update? (y/N)${NC}"
read -r response

if [[ ! "$response" =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}⏸️ Update cancelled${NC}"
    git branch -D "$BACKUP_BRANCH"
    exit 0
fi

# Attempt to merge
echo -e "${YELLOW}🔄 Merging VS Code updates...${NC}"
if git merge upstream/main --no-edit; then
    echo -e "${GREEN}✅ Merge successful!${NC}"

    # Test build
    echo -e "${YELLOW}🔨 Testing build...${NC}"
    if npm run compile; then
        echo -e "${GREEN}✅ Build successful!${NC}"

        # Clean up backup branch
        git branch -D "$BACKUP_BRANCH"

        echo -e "${GREEN}🎉 Levix successfully updated!${NC}"
        echo -e "${BLUE}Next steps:${NC}"
        echo "1. Run tests: npm test"
        echo "2. Test your AI features manually"
        echo "3. Push changes: git push origin main"

    else
        echo -e "${RED}❌ Build failed after merge${NC}"
        echo "Rolling back to backup..."
        git reset --hard "$BACKUP_BRANCH"
        git branch -D "$BACKUP_BRANCH"
        exit 1
    fi

else
    echo -e "${RED}❌ Merge conflicts detected${NC}"
    echo -e "${YELLOW}📝 Common conflict files in Levix:${NC}"
    echo "- product.json (Levix branding)"
    echo "- package.json (your repository info)"
    echo "- Any files you've customized for AI features"
    echo ""
    echo -e "${BLUE}To resolve:${NC}"
    echo "1. Edit conflicted files to keep your Levix customizations"
    echo "2. Run: git add <resolved-files>"
    echo "3. Run: git commit"
    echo "4. Test build: npm run compile"
    echo "5. Push: git push origin main"
    echo ""
    echo -e "${YELLOW}Backup branch created: ${BACKUP_BRANCH}${NC}"
    echo "If things go wrong, restore with: git reset --hard $BACKUP_BRANCH"
fi
