#!/usr/bin/env pwsh

<#
.SYNOPSIS
    Environment validation script for the auto-review-and-deploy tool
.DESCRIPTION
    This script checks if all required tools and configurations are in place
    before running the main automation script.
#>

# Color functions
function Write-Check {
    param([string]$Message, [bool]$Success)
    if ($Success) {
        Write-Host "✅ $Message" -ForegroundColor Green
    } else {
        Write-Host "❌ $Message" -ForegroundColor Red
    }
}

function Write-Info {
    param([string]$Message)
    Write-Host "ℹ️  $Message" -ForegroundColor Cyan
}

Write-Host "🔍 Environment Validation for Auto-Review Tool" -ForegroundColor Magenta
Write-Host "=" * 50 -ForegroundColor Magenta

$allChecksPass = $true

# Check 1: PowerShell version
Write-Info "Checking PowerShell version..."
$psVersion = $PSVersionTable.PSVersion
$psVersionOK = $psVersion.Major -ge 5
Write-Check "PowerShell version $psVersion $(if($psVersionOK){'(OK)'}else{'(Need 5.0+)'})" $psVersionOK
if (-not $psVersionOK) { $allChecksPass = $false }

# Check 2: Git installation
Write-Info "Checking Git installation..."
try {
    $gitVersion = git --version 2>$null
    $gitInstalled = $gitVersion -like "*git version*"
    Write-Check "Git installed: $gitVersion" $gitInstalled
} catch {
    Write-Check "Git not found in PATH" $false
    $gitInstalled = $false
}
if (-not $gitInstalled) { $allChecksPass = $false }

# Check 3: Git configuration
if ($gitInstalled) {
    Write-Info "Checking Git configuration..."
    $gitUser = git config user.name 2>$null
    $gitEmail = git config user.email 2>$null
    $gitConfigured = $gitUser -and $gitEmail
    Write-Check "Git user configured: $gitUser <$gitEmail>" $gitConfigured
    if (-not $gitConfigured) { $allChecksPass = $false }
}

# Check 4: GitHub CLI
Write-Info "Checking GitHub CLI..."
try {
    $ghVersion = gh --version 2>$null | Select-Object -First 1
    $ghInstalled = $ghVersion -like "*gh version*"
    Write-Check "GitHub CLI installed: $ghVersion" $ghInstalled
} catch {
    Write-Check "GitHub CLI not found in PATH" $false
    $ghInstalled = $false
}
if (-not $ghInstalled) { $allChecksPass = $false }

# Check 5: GitHub CLI authentication
if ($ghInstalled) {
    Write-Info "Checking GitHub CLI authentication..."
    try {
        # gh auth status can return exit code 1 if there are any failed accounts,
        # but we only care if there's at least one active account
        $authStatus = gh auth status 2>&1
        # Check for both "Logged in" and "Active account: true" to ensure we have an active login
        $hasActiveAccount = ($authStatus -match "Logged in to github\.com.*" -and $authStatus -match "Active account: true")
        Write-Check "GitHub CLI authenticated with active account" $hasActiveAccount
        if (-not $hasActiveAccount) { $allChecksPass = $false }
    } catch {
        Write-Check "GitHub CLI authentication check failed" $false
        $allChecksPass = $false
    }
}

# Check 6: GitHub Copilot CLI
Write-Info "Checking GitHub Copilot CLI..."
try {
    $null = copilot --help 2>$null
    $copilotInstalled = $true
    Write-Check "GitHub Copilot CLI available" $copilotInstalled
} catch {
    Write-Check "GitHub Copilot CLI not available" $false
    $copilotInstalled = $false
    $allChecksPass = $false
}

# Check 7: Current directory is a Git repository
Write-Info "Checking if current directory is a Git repository..."
$inGitRepo = Test-Path ".git"
Write-Check "Current directory is a Git repository" $inGitRepo
if (-not $inGitRepo) { $allChecksPass = $false }

# Check 8: Remote repository configured
if ($inGitRepo) {
    Write-Info "Checking remote repository configuration..."
    try {
        $remotes = git remote -v 2>$null
        $hasRemote = $remotes -and $remotes.Length -gt 0
        Write-Check "Remote repository configured" $hasRemote
        if ($hasRemote) {
            Write-Info "Configured remotes:"
            $remotes | ForEach-Object { Write-Host "    $_" -ForegroundColor Gray }
        } else {
            $allChecksPass = $false
        }
    } catch {
        Write-Check "Could not check remote repository" $false
        $allChecksPass = $false
    }
}

# Summary
Write-Host "`n" + "=" * 50 -ForegroundColor Magenta

if ($allChecksPass) {
    Write-Host "🎉 All checks passed! You can run the auto-review tool." -ForegroundColor Green
    Write-Host "`nTo start the automation, run:" -ForegroundColor Cyan
    Write-Host "  .\auto-review-and-deploy.bat" -ForegroundColor Yellow
    Write-Host "  OR" -ForegroundColor Cyan
    Write-Host "  .\auto-review-and-deploy.ps1" -ForegroundColor Yellow
} else {
    Write-Host "⚠️  Some checks failed. Please fix the issues above before running the tool." -ForegroundColor Red
    
    Write-Host "`n🔧 Quick fixes:" -ForegroundColor Yellow
    if (-not $gitInstalled) {
        Write-Host "  • Install Git: https://git-scm.com/download/windows" -ForegroundColor White
    }
    if ($gitInstalled -and -not $gitConfigured) {
        Write-Host "  • Configure Git:" -ForegroundColor White
        Write-Host "    git config --global user.name 'Your Name'" -ForegroundColor Gray
        Write-Host "    git config --global user.email 'your.email@example.com'" -ForegroundColor Gray
    }
    if (-not $ghInstalled) {
        Write-Host "  • Install GitHub CLI: https://cli.github.com/" -ForegroundColor White
    }
    if ($ghInstalled -and -not $authenticated) {
        Write-Host "  • Authenticate GitHub CLI: gh auth login" -ForegroundColor Gray
    }
    if (-not $copilotInstalled) {
        Write-Host "  • GitHub Copilot CLI: You can now activate it by calling 'copilot'" -ForegroundColor Gray
    }
    if (-not $inGitRepo) {
        Write-Host "  • Initialize Git repo: git init" -ForegroundColor Gray
        Write-Host "  • Or navigate to your Git repository directory" -ForegroundColor Gray
    }
}

Write-Host "`n📖 For more information, see SCRIPT-README.md" -ForegroundColor Cyan