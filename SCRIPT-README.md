# Auto Review and Deploy Tool

This tool automates the entire development workflow using GitHub Copilot CLI (activated by calling 'copilot') for code review and analysis.

## What it does

1. **🔍 Analyzes Changes**: Reads and analyzes all code changes in your repository
2. **📝 Code Review**: Uses GitHub Copilot CLI (activated by calling 'copilot') to perform automated code review
3. **📋 Documentation**: Creates summary and review documents in the `doc/` folder
4. **💾 Commits**: Commits all changes with descriptive messages
5. **🚀 Pushes**: Pushes changes to remote repository
6. **🔀 Pull Request**: Creates a pull request automatically

## Prerequisites

- **Git** configured with user.name and user.email
- **GitHub CLI** (`gh`) installed and authenticated
- **GitHub Copilot CLI**: You can now activate it by calling 'copilot'
- **PowerShell 7+** (recommended) or Windows PowerShell 5.1+

## Usage

### Option 1: Run the batch file (Easiest)
```cmd
auto-review-and-deploy.bat
```

### Option 2: Run PowerShell script directly
```powershell
# Basic usage
.\auto-review-and-deploy.ps1

# With custom branch name
.\auto-review-and-deploy.ps1 -BranchName "feature/my-new-feature"

# With custom commit message
.\auto-review-and-deploy.ps1 -CommitMessage "Add amazing new feature"

# With both custom branch and commit message
.\auto-review-and-deploy.ps1 -BranchName "feature/custom" -CommitMessage "Custom changes"
```

## Generated Files

The script creates two types of documentation in the `doc/` folder:

1. **Code Review** (`code-review-TIMESTAMP.md`):
   - Detailed analysis of changes
   - GitHub Copilot suggestions
   - Code diff analysis

2. **Summary** (`summary-TIMESTAMP.md`):
   - Project overview
   - Files changed
   - Workflow status
   - Next steps

## Features

- ✅ **Pre-flight Checks**: Validates Git config, Copilot CLI, and repository status
- ✅ **Automatic Branch Creation**: Creates timestamped branches if none specified
- ✅ **Smart Analysis**: Handles both modified and new files
- ✅ **Error Handling**: Comprehensive error handling with helpful messages
- ✅ **Colorful Output**: Easy-to-read colored console output
- ✅ **Documentation**: Auto-generates review and summary documentation
- ✅ **Pull Request**: Creates PR with detailed description and links

## Example Workflow

```
🚀 Starting Automated Code Review and Deployment Process
==================================================
ℹ️  Performing pre-flight checks...
✅ GitHub Copilot CLI is available
✅ Git is properly configured
✅ In a valid git repository

🚀 Step 1: Analyzing Current Changes
==================================================
ℹ️  Changes detected:
 M CounterApp/Program.cs
 A README.md
 A auto-review-and-deploy.ps1

🚀 Step 2: Performing Code Review with GitHub Copilot CLI
==================================================
✅ Created doc folder
ℹ️  Generating code review analysis...
✅ Code review saved to doc/code-review-2024-01-15_14-30-25.md

🚀 Step 3: Creating Summary Documentation
==================================================
✅ Summary documentation saved to doc/summary-2024-01-15_14-30-25.md

🚀 Step 4: Committing Changes
==================================================
✅ Added all changes to staging
✅ Committed changes with message: Auto-review: Add changes with automated review...

🚀 Step 5: Pushing to Remote Repository
==================================================
ℹ️  Creating new branch: auto-review-20240115-143025
✅ Created and switched to branch: auto-review-20240115-143025
✅ Pushed changes to origin/auto-review-20240115-143025

🚀 Step 6: Creating Pull Request
==================================================
✅ Pull request created successfully!
ℹ️  Pull Request URL: https://github.com/user/repo/pull/123

🎉 Process Complete!
==================================================
✅ All steps completed successfully
```

## Troubleshooting

### Common Issues

1. **"GitHub Copilot CLI is not installed"**
   - You can now activate GitHub Copilot by calling 'copilot'

2. **"Git is not configured"**
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@example.com"
   ```

3. **"Not in a git repository"**
   - Make sure you're running the script from the root of your git repository

4. **PowerShell execution policy error**
   - Run: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`
   - Or use the .bat file which bypasses this automatically

## Script Parameters

| Parameter | Type | Description | Example |
|-----------|------|-------------|---------|
| `BranchName` | String | Custom branch name | `"feature/my-branch"` |
| `CommitMessage` | String | Custom commit message | `"Add new feature"` |

## Security Notes

- The script only analyzes and commits changes in your local repository
- No sensitive information is sent to external services beyond normal Git/GitHub operations
- All generated documentation is stored locally in the `doc/` folder
- Review the generated files before pushing if handling sensitive code

---

*This tool is designed to streamline your development workflow while maintaining code quality through automated review and documentation.*