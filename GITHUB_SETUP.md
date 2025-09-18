# 🚀 GitHub Repository Setup Guide

This guide will help you set up the GitHub repository for `renvsubst` with automated cross-platform binary builds.

## 📋 Prerequisites

1. **GitHub CLI**: Install the GitHub CLI tool
   ```bash
   # macOS
   brew install gh
   
   # Ubuntu/Debian
   curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
   echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
   sudo apt update
   sudo apt install gh
   ```

2. **Authentication**: Log in to GitHub CLI
   ```bash
   gh auth login
   ```

## 🎯 Quick Setup

Run the automated setup script:

```bash
./setup-github-repo.sh
```

This script will:
- ✅ Check GitHub CLI installation and authentication
- 🔧 Initialize Git repository (if needed)
- 📝 Create `.gitignore`, `LICENSE`, and `CHANGELOG.md`
- 💾 Create initial commit
- 🌐 Create GitHub repository
- 📤 Push code to GitHub

## 🔧 Manual Setup (Alternative)

If you prefer to set up manually:

### 1. Initialize Git Repository

```bash
git init
git add .
git commit -m "Initial commit: Rust envsubst implementation"
```

### 2. Create GitHub Repository

```bash
gh repo create renvsubst \
    --description "A Rust implementation of envsubst - environment variable substitution utility" \
    --public \
    --source=. \
    --remote=origin \
    --push
```

## 🏗️ GitHub Actions Workflows

The repository includes three GitHub Actions workflows:

### 1. Continuous Integration (`.github/workflows/ci.yml`)
- **Triggers**: Push/PR to main/master
- **Jobs**: Check, Test, Format, Clippy, Security Audit
- **Platforms**: Ubuntu, macOS, Windows

### 2. Build and Release (`.github/workflows/build.yml`)
- **Triggers**: Push to main/master, Tags starting with 'v'
- **Builds**: Cross-platform binaries
- **Platforms**: 
  - Linux (x86_64, ARM64)
  - macOS (x86_64, ARM64)
  - Windows (x86_64)
- **Artifacts**: Compressed binaries uploaded to releases

### 3. Manual Release (`.github/workflows/release.yml`)
- **Triggers**: Manual workflow dispatch
- **Features**: Version bumping, tagging, release creation

## 🏷️ Creating Releases

### Automatic Release (via Git Tags)

1. Create and push a version tag:
   ```bash
   git tag v1.0.0
   git push origin v1.0.0
   ```

2. GitHub Actions will automatically:
   - Build binaries for all platforms
   - Create a GitHub release
   - Upload binary artifacts

### Manual Release (via GitHub Actions)

1. Go to your repository's Actions tab
2. Select "Release" workflow
3. Click "Run workflow"
4. Enter version (e.g., `v1.0.1`)
5. Click "Run workflow"

## 📦 Binary Artifacts

Each release will include binaries for:

| Platform | Architecture | File |
|----------|-------------|------|
| Linux | x86_64 | `envsubst-linux-x86_64.tar.gz` |
| Linux | ARM64 | `envsubst-linux-aarch64.tar.gz` |
| macOS | x86_64 | `envsubst-macos-x86_64.tar.gz` |
| macOS | ARM64 | `envsubst-macos-aarch64.tar.gz` |
| Windows | x86_64 | `envsubst-windows-x86_64.zip` |

## 🔍 Monitoring Builds

1. **View Actions**: Go to `https://github.com/YOUR_USERNAME/renvsubst/actions`
2. **Check Status**: Green checkmarks indicate successful builds
3. **Debug Issues**: Click on failed jobs to see logs

## 🛠️ Workflow Features

### Security
- ✅ Dependency caching for faster builds
- ✅ Security audits with `cargo audit`
- ✅ Cross-compilation with proper toolchains
- ✅ Binary stripping for smaller file sizes

### Quality Assurance
- ✅ Comprehensive test suite on multiple platforms
- ✅ Code formatting checks with `rustfmt`
- ✅ Linting with `clippy`
- ✅ Compilation checks

### Release Management
- ✅ Automatic version detection from tags
- ✅ Release notes generation
- ✅ Binary artifact organization
- ✅ Cross-platform archive creation

## 🚨 Troubleshooting

### Common Issues

1. **GitHub CLI not authenticated**
   ```bash
   gh auth status
   gh auth login
   ```

2. **Permission denied on scripts**
   ```bash
   chmod +x setup-github-repo.sh
   ```

3. **Build failures on ARM64 Linux**
   - The workflow installs cross-compilation tools automatically
   - Check the "Install cross-compilation tools" step in failed builds

4. **Release creation fails**
   - Ensure you have write permissions to the repository
   - Check that the tag doesn't already exist

### Getting Help

- 📖 Check the [GitHub Actions documentation](https://docs.github.com/en/actions)
- 🔍 Review workflow logs in the Actions tab
- 💬 Open an issue in the repository for specific problems

## 🎉 Next Steps

After setup:

1. 🏷️ Create your first release: `git tag v1.0.0 && git push origin v1.0.0`
2. 🔍 Monitor the build process in GitHub Actions
3. 📦 Download and test the generated binaries
4. 📝 Update `CHANGELOG.md` for future releases
5. 🚀 Share your project with the world!

---

**Happy coding! 🦀✨**
