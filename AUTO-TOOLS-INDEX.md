# 🚀 Automated Code Review and Deployment Tools

This repository now contains a complete automation suite for code review, documentation, and deployment using GitHub Copilot CLI.

## 📁 Created Files

### 🔧 Executable Scripts

| File | Purpose | How to Run |
|------|---------|------------|
| **`auto-review-and-deploy.bat`** | Main automation script (Windows) | Double-click or run `auto-review-and-deploy.bat` |
| **`auto-review-and-deploy.ps1`** | Main automation script (PowerShell) | `.\auto-review-and-deploy.ps1` |
| **`check-environment.ps1`** | Environment validation | `.\check-environment.ps1` |

### 📖 Documentation

| File | Purpose |
|------|---------|
| **`SCRIPT-README.md`** | Comprehensive guide for the automation tools |
| **`AUTO-TOOLS-INDEX.md`** | This file - overview of all created tools |

## 🎯 Quick Start

### Step 1: Validate Environment
```cmd
# Run this first to check if everything is set up correctly
.\check-environment.ps1
```

### Step 2: Fix Any Issues
Based on the validation results, you might need to:

```bash
# Authenticate with GitHub
gh auth login

# GitHub Copilot CLI is now available by calling 'copilot'
```

### Step 3: Run the Automation
```cmd
# Easiest way - just double-click or run:
auto-review-and-deploy.bat

# Or run PowerShell directly:
.\auto-review-and-deploy.ps1

# With custom options:
.\auto-review-and-deploy.ps1 -BranchName "feature/my-feature" -CommitMessage "My changes"
```

## 🔄 What the Automation Does

```mermaid
graph TD
    A[Start] --> B[Validate Environment]
    B --> C[Analyze Code Changes]
    C --> D[Generate Copilot Code Review]
    D --> E[Create Documentation]
    E --> F[Commit Changes]
    F --> G[Push to Remote]
    G --> H[Create Pull Request]
    H --> I[Complete! 🎉]
```

### Detailed Process:

1. **🔍 Pre-flight Checks**
   - Validates Git configuration
   - Checks GitHub CLI and Copilot extension
   - Ensures you're in a Git repository

2. **📊 Code Analysis**
   - Detects all modified and new files
   - Generates git diff for analysis

3. **🤖 AI Code Review**
   - Uses GitHub Copilot CLI to analyze changes
   - Provides suggestions and improvement recommendations
   - Identifies potential issues and best practices

4. **📝 Documentation Generation**
   - Creates detailed code review report
   - Generates project summary with change overview
   - Saves everything in the `doc/` folder with timestamps

5. **💾 Git Operations**
   - Commits all changes including new documentation
   - Creates a new branch (if specified)
   - Pushes to remote repository

6. **🔀 Pull Request**
   - Automatically creates a pull request
   - Includes detailed description with links to generated docs
   - Sets up proper labels and formatting

## 📋 Generated Documentation

After running the automation, you'll find in the `doc/` folder:

### `code-review-TIMESTAMP.md`
- Complete code analysis
- GitHub Copilot suggestions
- Diff analysis and recommendations
- Security and performance considerations

### `summary-TIMESTAMP.md`  
- Project overview
- List of changed files
- Workflow status
- Next steps and recommendations

## 🎛️ Customization Options

### Command Line Parameters

```powershell
# Custom branch name
.\auto-review-and-deploy.ps1 -BranchName "feature/awesome-feature"

# Custom commit message  
.\auto-review-and-deploy.ps1 -CommitMessage "Add revolutionary feature"

# Both options
.\auto-review-and-deploy.ps1 -BranchName "hotfix/bug-123" -CommitMessage "Fix critical bug #123"
```

### Environment Variables
You can set these in your PowerShell profile:
```powershell
$env:DEFAULT_BRANCH_PREFIX = "auto-review"
$env:DEFAULT_COMMIT_PREFIX = "Auto-review:"
```

## 🔧 Troubleshooting

### Common Issues and Solutions

| Issue | Solution |
|-------|----------|
| "GitHub Copilot CLI not found" | GitHub Copilot CLI is now available by calling 'copilot' |
| "Not authenticated with GitHub" | Run `gh auth login` |
| "Git not configured" | Set `git config --global user.name` and `user.email` |
| "PowerShell execution policy" | Use the `.bat` file or run `Set-ExecutionPolicy RemoteSigned` |
| "Not in git repository" | Navigate to your project root or run `git init` |

### Debug Mode
Add `-Verbose` to any PowerShell command for detailed output:
```powershell
.\auto-review-and-deploy.ps1 -Verbose
```

## 📊 Example Output

```
🚀 Starting Automated Code Review and Deployment Process
==================================================
✅ GitHub Copilot CLI is available
✅ Git is properly configured
✅ In a valid git repository

🚀 Step 1: Analyzing Current Changes
==================================================
ℹ️  Changes detected:
 M CounterApp/Program.cs
 A auto-review-and-deploy.ps1
 A SCRIPT-README.md

🚀 Step 2: Performing Code Review with GitHub Copilot CLI
==================================================
✅ Code review saved to doc/code-review-2024-01-15_14-30-25.md

🚀 Step 3: Creating Summary Documentation  
==================================================
✅ Summary documentation saved to doc/summary-2024-01-15_14-30-25.md

🚀 Step 4: Committing Changes
==================================================
✅ Committed changes with message: Auto-review: Add automation tools

🚀 Step 5: Pushing to Remote Repository
==================================================
✅ Pushed changes to origin/auto-review-20240115-143025

🚀 Step 6: Creating Pull Request
==================================================
✅ Pull request created successfully!
ℹ️  Pull Request URL: https://github.com/user/repo/pull/123

🎉 Process Complete!
```

## 🔐 Security Notes

- Scripts only operate on your local repository
- No sensitive data is sent to external services
- All operations use standard Git and GitHub CLI commands
- Generated documentation is stored locally
- Review generated files before pushing sensitive code

## 🤝 Contributing

To improve these automation tools:

1. Test the current scripts
2. Identify areas for improvement
3. Create feature requests or bug reports
4. Submit pull requests with enhancements

## 📞 Support

If you encounter issues:

1. Run `.\check-environment.ps1` to validate setup
2. Check the `SCRIPT-README.md` for detailed documentation
3. Review the generated error messages
4. Ensure all prerequisites are installed

---

*🎉 You now have a complete automation suite for code review and deployment! The tools will help maintain code quality while streamlining your development workflow.*

**Next Steps:**
1. Run `.\check-environment.ps1` to validate your setup
2. Fix any issues identified
3. Run `auto-review-and-deploy.bat` to start automating!

Happy coding! 🚀