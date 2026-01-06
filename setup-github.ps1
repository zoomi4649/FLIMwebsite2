# PowerShell script to set up GitHub remote repository
# Run this after creating a repository on GitHub

Write-Host "GitHub Repository Setup Script" -ForegroundColor Green
Write-Host "==============================" -ForegroundColor Green
Write-Host ""

# Check if remote already exists
$remoteExists = git remote -v 2>&1
if ($remoteExists -notmatch "fatal") {
    Write-Host "Current remotes:" -ForegroundColor Yellow
    git remote -v
    Write-Host ""
    $overwrite = Read-Host "Remote already exists. Overwrite? (y/n)"
    if ($overwrite -ne "y") {
        Write-Host "Exiting..." -ForegroundColor Red
        exit
    }
}

Write-Host "Please provide your GitHub repository URL:" -ForegroundColor Cyan
Write-Host "Example: https://github.com/username/FLIMage.git" -ForegroundColor Gray
Write-Host "Or: git@github.com:username/FLIMage.git" -ForegroundColor Gray
Write-Host ""
$repoUrl = Read-Host "Repository URL"

if ($repoUrl) {
    # Remove existing origin if it exists
    git remote remove origin 2>$null
    
    # Add new remote
    git remote add origin $repoUrl
    
    Write-Host ""
    Write-Host "Remote 'origin' added successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Push your code: git push -u origin master" -ForegroundColor White
    Write-Host "   (or 'git push -u origin main' if your default branch is 'main')" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. Verify remote: git remote -v" -ForegroundColor White
    Write-Host ""
    
    # Ask if user wants to push now
    $pushNow = Read-Host "Push to GitHub now? (y/n)"
    if ($pushNow -eq "y") {
        $branch = Read-Host "Branch name (master/main) [default: master]"
        if ([string]::IsNullOrWhiteSpace($branch)) {
            $branch = "master"
        }
        Write-Host ""
        Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
        git push -u origin $branch
    }
} else {
    Write-Host "No URL provided. Exiting..." -ForegroundColor Red
}
