#!/bin/bash
# Deploy to GitHub Pages

echo "Deploying SEO Audit API landing page..."

# Check if we're in a git repo
if [ ! -d .git ]; then
  echo "Initializing git repository..."
  git init
  git add .
  git commit -m "Initial commit: SEO Audit API landing page"
fi

# Add remote if not exists
if ! git remote | grep -q origin; then
  echo "Please add your GitHub remote:"
  echo "git remote add origin https://github.com/hustleinspector/seo-audit-free.git"
fi

# Deploy to gh-pages branch
echo "Deploying to GitHub Pages..."
git checkout --orphan gh-pages
git add .
git commit -m "Deploy landing page"
git push -f origin gh-pages

echo "✅ Deployment complete!"
echo "🌐 Live at: https://hustleinspector.github.io/seo-audit-free/"