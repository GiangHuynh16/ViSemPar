#!/bin/bash

# GitHub Setup Helper Script
# Helps you push the project to GitHub

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                                                              ║"
echo "║              GitHub Setup for AMR Parser                     ║"
echo "║                                                              ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install git first."
    exit 1
fi

echo "✓ Git is installed"
echo ""

# Initialize git repo if not already
if [ ! -d .git ]; then
    echo "📦 Initializing Git repository..."
    git init
    echo "✓ Git repository initialized"
else
    echo "✓ Git repository already exists"
fi

# Check if gitignore exists
if [ ! -f .gitignore ]; then
    echo "⚠️  Warning: .gitignore not found"
else
    echo "✓ .gitignore found"
fi

# Get repository details
echo ""
echo "Please provide your GitHub repository details:"
echo ""

read -p "GitHub username: " github_user
read -p "Repository name (e.g., vietnamese-amr-parser): " repo_name

if [ -z "$github_user" ] || [ -z "$repo_name" ]; then
    echo "❌ Username and repository name are required"
    exit 1
fi

repo_url="https://github.com/$github_user/$repo_name.git"

echo ""
echo "Repository URL: $repo_url"
echo ""

# Ask for confirmation
read -p "Is this correct? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

# Check if remote exists
if git remote | grep -q 'origin'; then
    echo "⚠️  Remote 'origin' already exists"
    read -p "Do you want to update it? (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git remote remove origin
        git remote add origin $repo_url
        echo "✓ Remote updated"
    fi
else
    git remote add origin $repo_url
    echo "✓ Remote added"
fi

# Check what's not tracked
echo ""
echo "Files to be added:"
echo ""
git status -s

echo ""
read -p "Do you want to commit and push? (y/N) " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled. You can manually commit later with:"
    echo "  git add ."
    echo "  git commit -m 'Initial commit: Vietnamese AMR Parser'"
    echo "  git push -u origin main"
    exit 0
fi

# Add all files
echo ""
echo "📝 Adding files..."
git add .

# Commit
echo "💾 Creating commit..."
git commit -m "Initial commit: Vietnamese AMR Parser - Improved Pipeline

Features:
- Co-reference preservation in preprocessing
- Smart variable assignment in postprocessing  
- Modular architecture
- One-command execution
- SMATCH evaluation
- Hugging Face integration

Expected SMATCH F1: 0.54-0.58 (improved from 0.30)"

# Get current branch
current_branch=$(git branch --show-current)

# If no branch, create main
if [ -z "$current_branch" ]; then
    git branch -M main
    current_branch="main"
fi

# Push
echo "🚀 Pushing to GitHub..."
git push -u origin $current_branch

if [ $? -eq 0 ]; then
    echo ""
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║                                                              ║"
    echo "║                    ✅ SUCCESS!                              ║"
    echo "║                                                              ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Your repository is now on GitHub:"
    echo "🔗 $repo_url"
    echo ""
    echo "View it at:"
    echo "🌐 https://github.com/$github_user/$repo_name"
    echo ""
    echo "Next steps:"
    echo "  1. Add a description on GitHub"
    echo "  2. Add topics/tags for visibility"
    echo "  3. Create a release for VLSP 2025"
    echo ""
else
    echo ""
    echo "❌ Push failed. This might be because:"
    echo "  1. Repository doesn't exist on GitHub yet"
    echo "     → Create it at: https://github.com/new"
    echo "  2. Authentication failed"
    echo "     → Set up: git config --global credential.helper store"
    echo "  3. Branch protection"
    echo "     → Check repository settings"
    echo ""
    echo "You can try pushing manually:"
    echo "  git push -u origin $current_branch"
fi
