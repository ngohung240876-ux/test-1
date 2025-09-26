#!/usr/bin/env pwsh

# Quick test to show the enhanced summary working properly

# Create a simple change to Program.cs to trigger C# analysis
Write-Host "Creating test changes..."

# Add a comment to Program.cs
$programPath = "CounterApp/Program.cs"
$content = Get-Content $programPath -Raw
$content = $content -replace "// Counter program", "// Enhanced Counter Application - Now with emojis!"
$content | Out-File $programPath -Encoding UTF8 -NoNewline

Write-Host "✅ Modified Program.cs"

# Now run the auto-review script
Write-Host "Running auto-review script..."
.\auto-review-and-deploy.ps1 -BranchName "demo/enhanced-summary-showcase" -CommitMessage "Showcase enhanced code quality summary with C# analysis"