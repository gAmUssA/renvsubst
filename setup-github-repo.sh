#!/bin/bash

# 🚀 GitHub Repository Setup Script for renvsubst
# This script helps you create and configure a GitHub repository

set -e

# Colors for output
RED='\033[31m'
GREEN='\033[32m'
YELLOW='\033[33m'
BLUE='\033[34m'
RESET='\033[0m'

echo -e "${BLUE}🚀 GitHub Repository Setup for renvsubst${RESET}"
echo "=============================================="
echo

# Check if GitHub CLI is installed
if ! command -v gh &> /dev/null; then
    echo -e "${RED}❌ GitHub CLI (gh) is not installed.${RESET}"
    echo -e "${YELLOW}Please install it first:${RESET}"
    echo "  macOS: brew install gh"
    echo "  Linux: https://github.com/cli/cli/blob/trunk/docs/install_linux.md"
    echo "  Windows: https://github.com/cli/cli/releases"
    exit 1
fi

# Check if user is logged in to GitHub CLI
if ! gh auth status &> /dev/null; then
    echo -e "${YELLOW}⚠️  You're not logged in to GitHub CLI.${RESET}"
    echo -e "${BLUE}Please log in first:${RESET}"
    echo "  gh auth login"
    exit 1
fi

echo -e "${GREEN}✅ GitHub CLI is installed and authenticated${RESET}"
echo

# Get repository details
REPO_NAME="renvsubst"
REPO_DESCRIPTION="A Rust implementation of envsubst - environment variable substitution utility"

echo -e "${BLUE}📝 Repository Details:${RESET}"
echo "  Name: $REPO_NAME"
echo "  Description: $REPO_DESCRIPTION"
echo

# Ask for confirmation
read -p "$(echo -e ${YELLOW}Create GitHub repository? [y/N]: ${RESET})" -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}⚠️  Repository creation cancelled.${RESET}"
    exit 0
fi

# Initialize git repository if not already initialized
if [ ! -d ".git" ]; then
    echo -e "${BLUE}🔧 Initializing Git repository...${RESET}"
    git init
    echo -e "${GREEN}✅ Git repository initialized${RESET}"
fi

# Create .gitignore if it doesn't exist
if [ ! -f ".gitignore" ]; then
    echo -e "${BLUE}📝 Creating .gitignore...${RESET}"
    cat > .gitignore << 'EOF'
# Rust
/target/
**/*.rs.bk
Cargo.lock

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Logs
*.log

# Temporary files
*.tmp
*.temp
/tmp/
EOF
    echo -e "${GREEN}✅ .gitignore created${RESET}"
fi

# Create LICENSE file
if [ ! -f "LICENSE" ]; then
    echo -e "${BLUE}📄 Creating MIT LICENSE...${RESET}"
    cat > LICENSE << EOF
MIT License

Copyright (c) $(date +%Y) $(git config user.name || echo "Your Name")

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF
    echo -e "${GREEN}✅ LICENSE created${RESET}"
fi

# Create CHANGELOG.md
if [ ! -f "CHANGELOG.md" ]; then
    echo -e "${BLUE}📝 Creating CHANGELOG.md...${RESET}"
    cat > CHANGELOG.md << 'EOF'
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial implementation of envsubst in Rust
- Support for `$VARIABLE` and `${VARIABLE}` syntax
- Variables mode (`-v/--variables`) to list variables
- Selective substitution based on shell format
- Cross-platform binary builds via GitHub Actions
- Comprehensive test suite
- Documentation and examples

### Security
- Only supports basic variable substitution (no shell expansions for security)

## [1.0.0] - $(date +%Y-%m-%d)

### Added
- Initial release of renvsubst
- Full compatibility with GNU envsubst
- Cross-platform support (Linux, macOS, Windows)
- Multiple architectures (x86_64, ARM64)
EOF
    echo -e "${GREEN}✅ CHANGELOG.md created${RESET}"
fi

# Add all files to git
echo -e "${BLUE}📦 Adding files to git...${RESET}"
git add .
echo -e "${GREEN}✅ Files added to git${RESET}"

# Create initial commit if needed
if ! git rev-parse --verify HEAD &> /dev/null; then
    echo -e "${BLUE}💾 Creating initial commit...${RESET}"
    git commit -m "Initial commit: Rust envsubst implementation

- Complete envsubst functionality
- Cross-platform GitHub Actions build
- Comprehensive test suite
- Documentation and examples"
    echo -e "${GREEN}✅ Initial commit created${RESET}"
fi

# Create GitHub repository
echo -e "${BLUE}🌐 Creating GitHub repository...${RESET}"
gh repo create "$REPO_NAME" \
    --description "$REPO_DESCRIPTION" \
    --public \
    --source=. \
    --remote=origin \
    --push

echo -e "${GREEN}✅ GitHub repository created and pushed!${RESET}"
echo

# Display next steps
echo -e "${BLUE}🎉 Repository Setup Complete!${RESET}"
echo "=================================="
echo
echo -e "${GREEN}Repository URL:${RESET} $(gh repo view --web --json url -q .url)"
echo
echo -e "${YELLOW}Next Steps:${RESET}"
echo "1. 🏷️  Create a release tag to trigger binary builds:"
echo "   git tag v1.0.0"
echo "   git push origin v1.0.0"
echo
echo "2. 🔍 Check GitHub Actions:"
echo "   $(gh repo view --web --json url -q .url)/actions"
echo
echo "3. 📦 Download binaries from releases:"
echo "   $(gh repo view --web --json url -q .url)/releases"
echo
echo -e "${GREEN}✨ Happy coding!${RESET}"
