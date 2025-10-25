# GitHub Setup Script for AlgoAppIOS
# Auto-upload project to GitHub

Write-Host "Setting up Git repository for AlgoAppIOS..." -ForegroundColor Green
Write-Host ""

# Check Git
Write-Host "Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version
    Write-Host "Git found: $gitVersion" -ForegroundColor Green
}
catch {
    Write-Host "Git is not installed!" -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}
Write-Host ""

# Git configuration
Write-Host "Git configuration..." -ForegroundColor Cyan
$userName = Read-Host "Enter your name (e.g., John Doe)"
$userEmail = Read-Host "Enter your email"

git config --global user.name "$userName"
git config --global user.email "$userEmail"
Write-Host "Git config set successfully" -ForegroundColor Green
Write-Host ""

# Initialize repository
Write-Host "Initializing Git repository..." -ForegroundColor Yellow
if (Test-Path .git) {
    Write-Host "Git repository already exists" -ForegroundColor Yellow
} else {
    git init
    Write-Host "Git repository initialized" -ForegroundColor Green
}
Write-Host ""

# Switch to main branch
Write-Host "Switching to main branch..." -ForegroundColor Yellow
git branch -M main
Write-Host "Main branch created" -ForegroundColor Green
Write-Host ""

# Add files
Write-Host "Adding files to Git..." -ForegroundColor Yellow
git add .
Write-Host "Files added" -ForegroundColor Green
Write-Host ""

# Commit
Write-Host "Creating commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Flutter iOS app for Astrocoins"
if ($LASTEXITCODE -eq 0) {
    Write-Host "Commit created" -ForegroundColor Green
} else {
    Write-Host "Commit already exists or no changes" -ForegroundColor Yellow
}
Write-Host ""

# Repository URL
Write-Host "Remote repository setup..." -ForegroundColor Cyan
Write-Host ""
Write-Host "Create a repository on GitHub:" -ForegroundColor Yellow
Write-Host "1. Open https://github.com/new" -ForegroundColor White
Write-Host "2. Repository name: AlgoAppIOS" -ForegroundColor White
Write-Host "3. Choose Public or Private" -ForegroundColor White
Write-Host "4. DO NOT add README, .gitignore, or license" -ForegroundColor White
Write-Host "5. Click 'Create repository'" -ForegroundColor White
Write-Host ""

$repoUrl = Read-Host "Paste your repository URL (e.g., https://github.com/username/AlgoAppIOS.git)"

# Remove existing remote
$existingRemote = git remote -v 2>&1
if ($existingRemote -match "origin") {
    Write-Host "Removing existing remote..." -ForegroundColor Yellow
    git remote remove origin
}

git remote add origin $repoUrl
Write-Host "Remote repository added" -ForegroundColor Green
Write-Host ""

# Push to GitHub
Write-Host "Uploading to GitHub..." -ForegroundColor Yellow
Write-Host "You may need to login to GitHub..." -ForegroundColor Cyan
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SUCCESS! Project uploaded to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Project on GitHub: $repoUrl" -ForegroundColor White
    Write-Host "2. Register on Codemagic: https://codemagic.io/signup" -ForegroundColor White
    Write-Host "3. Connect AlgoAppIOS repository" -ForegroundColor White
    Write-Host "4. Start the build!" -ForegroundColor White
    Write-Host ""
    Write-Host "See QUICK_CLOUD_START.md for details" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Ready for cloud build!" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "Upload error" -ForegroundColor Red
    Write-Host ""
    Write-Host "Possible reasons:" -ForegroundColor Yellow
    Write-Host "1. Wrong repository URL" -ForegroundColor White
    Write-Host "2. No access rights" -ForegroundColor White
    Write-Host "3. Need to login to GitHub" -ForegroundColor White
    Write-Host ""
    Write-Host "Try:" -ForegroundColor Cyan
    Write-Host "git push -u origin main" -ForegroundColor White
}

