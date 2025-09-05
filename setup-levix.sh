#!/bin/bash

# Levix Repository Setup Script
# This script helps set up your Levix repository and push it to GitHub

echo "🚀 Setting up Levix Repository..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Step 1: Checking current git status...${NC}"
git status

echo -e "\n${YELLOW}Step 2: Removing Microsoft VS Code origin...${NC}"
git remote remove origin
echo -e "${GREEN}✅ Removed original VS Code remote${NC}"

echo -e "\n${YELLOW}Step 3: Adding your Levix repository as origin...${NC}"
git remote add origin https://github.com/VishruthSai123/levix.git
echo -e "${GREEN}✅ Added Levix repository as origin${NC}"

echo -e "\n${BLUE}Current remotes:${NC}"
git remote -v

echo -e "\n${YELLOW}Step 4: Staging all changes...${NC}"
git add .
echo -e "${GREEN}✅ Staged all files${NC}"

echo -e "\n${YELLOW}Step 5: Committing Levix rebrand...${NC}"
git commit -m "🎉 Initial Levix rebrand from VS Code OSS

- Updated product.json with Levix branding
- Modified package.json for Levix identity  
- Updated README.md with Levix description and features
- Enhanced LICENSE.txt with proper attribution
- Added CONTRIBUTING-LEVIX.md with project guidelines
- Added setup documentation"

echo -e "${GREEN}✅ Committed changes${NC}"

echo -e "\n${YELLOW}Step 6: Ready to push to GitHub!${NC}"
echo -e "${RED}IMPORTANT:${NC} Make sure you have created the 'levix' repository on GitHub first!"
echo -e "Go to: ${BLUE}https://github.com/VishruthSai123${NC} and create a new repository named 'levix'"
echo ""
echo -e "When ready, run: ${GREEN}git push -u origin main${NC}"

echo -e "\n${GREEN}🎉 Levix setup complete!${NC}"
echo -e "Next steps:"
echo -e "1. Create the repository on GitHub"
echo -e "2. Run: git push -u origin main"
echo -e "3. Start building AI features!"