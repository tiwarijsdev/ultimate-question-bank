#!/bin/bash
# GitHub Pages Deployment Script
# Run this after creating your GitHub repository

echo "=========================================="
echo "  GitHub Pages Deployment Guide"
echo "=========================================="
echo ""
echo "📋 Prerequisites:"
echo "   ✓ Git initialized"
echo "   ✓ Create GitHub repository (PUBLIC)"
echo ""
echo "🔗 After creating repository on GitHub, note your repository URL:"
echo "   Format: https://github.com/YOUR-USERNAME/YOUR-REPO-NAME.git"
echo ""
echo "=========================================="
echo ""

# Change to project directory
cd /home/ashish/projects/QBS

# Configure git (if not already configured)
echo "⚙️  Step 1: Configure Git (if needed)"
echo ""
read -p "Enter your GitHub username: " username
read -p "Enter your GitHub email: " email

git config user.name "$username"
git config user.email "$email"

echo ""
echo "✅ Git configured!"
echo ""

# Add all files
echo "📦 Step 2: Adding files to Git..."
git add index.html javascript.html reactjs.html dotnet.html sql.html logical.html styles.css README.md DEPLOYMENT.md .gitignore

echo "✅ Files added!"
echo ""

# Commit
echo "💾 Step 3: Creating commit..."
git commit -m "Initial commit: Developer Q&A Hub with 225+ questions"

echo "✅ Committed!"
echo ""

# Rename branch to main
echo "🔀 Step 4: Renaming branch to 'main'..."
git branch -M main

echo "✅ Branch renamed!"
echo ""

# Add remote
echo "🔗 Step 5: Connect to GitHub repository"
echo ""
read -p "Enter your GitHub repository URL: " repo_url
git remote add origin "$repo_url"

echo "✅ Remote added!"
echo ""

# Push to GitHub
echo "🚀 Step 6: Pushing to GitHub..."
git push -u origin main

echo ""
echo "=========================================="
echo "  ✅ DEPLOYMENT SUCCESSFUL!"
echo "=========================================="
echo ""
echo "📝 Next Steps:"
echo "1. Go to your GitHub repository"
echo "2. Click 'Settings' tab"
echo "3. Click 'Pages' in the left sidebar"
echo "4. Under 'Source', select 'main' branch"
echo "5. Click 'Save'"
echo "6. Wait 1-2 minutes"
echo ""
echo "🌐 Your site will be live at:"
echo "   https://$username.github.io/YOUR-REPO-NAME/"
echo ""
echo "=========================================="

