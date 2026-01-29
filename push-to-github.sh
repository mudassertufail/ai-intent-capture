#!/bin/bash
# Script to push project knowledge capture to GitHub

set -e

cd "$(dirname "$0")"

echo "🚀 Setting up git and pushing to GitHub..."
echo ""

# Remove existing .git if corrupted
if [ -d ".git" ]; then
  echo "📦 Removing existing .git directory..."
  rm -rf .git
fi

# Initialize git
echo "📦 Initializing git repository..."
git init

# Add all files
echo "📋 Adding files..."
git add .

# Commit
echo "💾 Committing files..."
git commit -m "Initial commit: Project knowledge capture system with CLI"

# Check if remote already exists
if git remote get-url origin >/dev/null 2>&1; then
  echo "🔄 Remote 'origin' already exists, updating URL..."
  git remote set-url origin https://github.com/mudassertufail/ai-intent-capture.git
else
  echo "🔗 Adding remote repository..."
  git remote add origin https://github.com/mudassertufail/ai-intent-capture.git
fi

# Set branch to main
echo "🌿 Setting branch to main..."
git branch -M main

# Push
echo "⬆️  Pushing to GitHub..."
echo ""
echo "⚠️  If you get authentication errors, you may need to:"
echo "   1. Use GitHub CLI: gh auth login"
echo "   2. Or use SSH: git remote set-url origin git@github.com:mudassertufail/ai-intent-capture.git"
echo "   3. Or use a Personal Access Token"
echo ""
git push -u origin main

echo ""
echo "✅ Successfully pushed to GitHub!"
echo "📍 Repository: https://github.com/mudassertufail/ai-intent-capture"
echo ""
echo "🧪 Test the CLI in another project:"
echo "   curl -o intent-capture https://raw.githubusercontent.com/mudassertufail/ai-intent-capture/main/intent-capture"
echo "   chmod +x intent-capture"
echo "   ./intent-capture init"
