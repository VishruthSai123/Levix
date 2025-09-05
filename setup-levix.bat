@echo off
REM Levix Repository Setup Script for Windows
REM This script helps set up your Levix repository and push it to GitHub

echo 🚀 Setting up Levix Repository...

echo.
echo Step 1: Checking current git status...
git status

echo.
echo Step 2: Removing Microsoft VS Code origin...
git remote remove origin
echo ✅ Removed original VS Code remote

echo.
echo Step 3: Adding your Levix repository as origin...
git remote add origin https://github.com/VishruthSai123/levix.git
echo ✅ Added Levix repository as origin

echo.
echo Current remotes:
git remote -v

echo.
echo Step 4: Staging all changes...
git add .
echo ✅ Staged all files

echo.
echo Step 5: Committing Levix rebrand...
git commit -m "🎉 Initial Levix rebrand from VS Code OSS - Updated product.json with Levix branding - Modified package.json for Levix identity - Updated README.md with Levix description and features - Enhanced LICENSE.txt with proper attribution - Added CONTRIBUTING-LEVIX.md with project guidelines - Added setup documentation"
echo ✅ Committed changes

echo.
echo Step 6: Ready to push to GitHub!
echo IMPORTANT: Make sure you have created the 'levix' repository on GitHub first!
echo Go to: https://github.com/VishruthSai123 and create a new repository named 'levix'
echo.
echo When ready, run: git push -u origin main

echo.
echo 🎉 Levix setup complete!
echo Next steps:
echo 1. Create the repository on GitHub
echo 2. Run: git push -u origin main  
echo 3. Start building AI features!

pause