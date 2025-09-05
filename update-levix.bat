@echo off
REM Levix Update Script for Windows
REM Safely updates Levix with latest VS Code OSS changes

echo 🔄 Levix Update Script
echo This script will update Levix with the latest VS Code OSS changes
echo.

REM Check if we're in a git repository
git rev-parse --git-dir >nul 2>&1
if errorlevel 1 (
    echo ❌ Error: Not in a git repository
    pause
    exit /b 1
)

REM Check if upstream remote exists
git remote | findstr "upstream" >nul
if errorlevel 1 (
    echo ⚠️ Adding upstream remote...
    git remote add upstream https://github.com/microsoft/vscode.git
    echo ✅ Added upstream remote
)

REM Create backup branch
for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set datetime=%%I
set BACKUP_BRANCH=backup-%datetime:~0,8%-%datetime:~8,6%
echo 📦 Creating backup branch: %BACKUP_BRANCH%
git checkout -b %BACKUP_BRANCH%
git checkout main

REM Fetch latest changes from upstream
echo 📥 Fetching latest VS Code changes...
git fetch upstream

REM Check if there are updates
git merge-base --is-ancestor HEAD upstream/main
if not errorlevel 1 (
    echo ✅ Levix is already up to date with VS Code OSS
    git branch -D %BACKUP_BRANCH%
    pause
    exit /b 0
)

REM Show what's new
echo 📋 New changes in VS Code OSS:
git log --oneline --graph HEAD..upstream/main | head -20

echo.
echo 🤔 Do you want to proceed with the update? (y/N)
set /p response=
if /i not "%response%"=="y" (
    echo ⏸️ Update cancelled
    git branch -D %BACKUP_BRANCH%
    pause
    exit /b 0
)

REM Attempt to merge
echo 🔄 Merging VS Code updates...
git merge upstream/main --no-edit
if not errorlevel 1 (
    echo ✅ Merge successful!

    REM Test build
    echo 🔨 Testing build...
    npm run compile
    if not errorlevel 1 (
        echo ✅ Build successful!

        REM Clean up backup branch
        git branch -D %BACKUP_BRANCH%

        echo 🎉 Levix successfully updated!
        echo Next steps:
        echo 1. Run tests: npm test
        echo 2. Test your AI features manually
        echo 3. Push changes: git push origin main

    ) else (
        echo ❌ Build failed after merge
        echo Rolling back to backup...
        git reset --hard %BACKUP_BRANCH%
        git branch -D %BACKUP_BRANCH%
        pause
        exit /b 1
    )

) else (
    echo ❌ Merge conflicts detected
    echo 📝 Common conflict files in Levix:
    echo - product.json (Levix branding)
    echo - package.json (your repository info)
    echo - Any files you've customized for AI features
    echo.
    echo To resolve:
    echo 1. Edit conflicted files to keep your Levix customizations
    echo 2. Run: git add ^<resolved-files^>
    echo 3. Run: git commit
    echo 4. Test build: npm run compile
    echo 5. Push: git push origin main
    echo.
    echo Backup branch created: %BACKUP_BRANCH%
    echo If things go wrong, restore with: git reset --hard %BACKUP_BRANCH%
)

pause
