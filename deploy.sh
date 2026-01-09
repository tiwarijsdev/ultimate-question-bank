#!/bin/bash

echo "=========================================="
echo "  Developer Q&A Hub - Quick Deployment  "
echo "=========================================="
echo ""
echo "Choose your deployment method:"
echo ""
echo "1. GitHub Pages (Recommended for beginners)"
echo "2. Netlify (Easiest - Drag & Drop)"
echo "3. Vercel (Fast & Modern)"
echo "4. Just initialize Git (I'll deploy manually)"
echo ""
read -p "Enter your choice (1-4): " choice

case $choice in
    1)
        echo ""
        echo "📦 Setting up for GitHub Pages..."
        echo ""
        echo "Steps to follow:"
        echo "1. Create a GitHub account at https://github.com"
        echo "2. Create a new repository (name: developer-qa-hub)"
        echo "3. Make it PUBLIC"
        echo "4. Run these commands:"
        echo ""
        echo "   cd /home/ashish/projects/QBS"
        echo "   git init"
        echo "   git add ."
        echo "   git commit -m 'Initial commit: Developer Q&A Hub'"
        echo "   git branch -M main"
        echo "   git remote add origin https://github.com/YOUR-USERNAME/developer-qa-hub.git"
        echo "   git push -u origin main"
        echo ""
        echo "5. Go to repository Settings → Pages"
        echo "6. Select 'main' branch as source"
        echo "7. Your site will be live at: https://YOUR-USERNAME.github.io/developer-qa-hub/"
        echo ""
        ;;
    2)
        echo ""
        echo "🚀 Deploying to Netlify..."
        echo ""
        echo "Visit: https://app.netlify.com/drop"
        echo ""
        echo "Then simply drag and drop your QBS folder!"
        echo "Your site will be live instantly with a URL like:"
        echo "https://random-name-12345.netlify.app"
        echo ""
        xdg-open "https://app.netlify.com/drop" 2>/dev/null || open "https://app.netlify.com/drop" 2>/dev/null
        ;;
    3)
        echo ""
        echo "⚡ Deploying to Vercel..."
        echo ""
        echo "Visit: https://vercel.com/new"
        echo ""
        echo "1. Sign up with GitHub"
        echo "2. Import your repository"
        echo "3. Click Deploy"
        echo ""
        xdg-open "https://vercel.com/new" 2>/dev/null || open "https://vercel.com/new" 2>/dev/null
        ;;
    4)
        echo ""
        echo "🔧 Initializing Git repository..."
        cd /home/ashish/projects/QBS
        
        if [ -d .git ]; then
            echo "Git repository already exists!"
        else
            git init
            echo "Git initialized!"
        fi
        
        echo ""
        echo "Files to commit:"
        echo "  - index.html"
        echo "  - javascript.html"
        echo "  - reactjs.html"
        echo "  - dotnet.html"
        echo "  - sql.html"
        echo "  - logical.html"
        echo "  - styles.css"
        echo ""
        echo "Next steps:"
        echo "1. git add ."
        echo "2. git commit -m 'Initial commit'"
        echo "3. Create repository on GitHub"
        echo "4. git remote add origin YOUR-REPO-URL"
        echo "5. git push -u origin main"
        ;;
    *)
        echo "Invalid choice!"
        exit 1
        ;;
esac

echo ""
echo "✅ For detailed instructions, see: DEPLOYMENT.md"
echo ""

