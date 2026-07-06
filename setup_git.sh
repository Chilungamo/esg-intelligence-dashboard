#!/bin/bash
# ESG Intelligence Dashboard — Git Setup Script
# Run this once after cloning / first time setup

set -e

echo "🌱 Initializing ESG Intelligence Dashboard repository..."

# Init
git init
git branch -M main

# Ignore
cat > .gitignore << 'EOF'
node_modules/
.DS_Store
*.pyc
__pycache__/
.ipynb_checkpoints/
.env
dist/
*.log
EOF

# Initial commit
git add .
git commit -m "feat: initial scaffold — ESG Intelligence Dashboard v0.1

- index.html: single-file React dashboard (no build step)
- data/esg_seed_data.json: normalized ESG seed data
  - 12 companies across 9 industries
  - 5 raters: MSCI, Sustainalytics, LSEG, S&P Global, CDP
  - 7 frameworks: GRI, SASB, TCFD, ISSB, CSRD/ESRS, SEC, CDP
- README.md: full methodology, data sources, roadmap"

# Feature branches
git checkout -b feature/live-data-pipeline
git checkout main

git checkout -b feature/scope-emissions-tracker
git checkout main

git checkout -b feature/regulatory-timeline
git checkout main

git checkout -b feature/portfolio-aggregator
git checkout main

echo ""
echo "✅ Repository initialized with branches:"
echo "   main                      ← production"
echo "   feature/live-data-pipeline"
echo "   feature/scope-emissions-tracker"
echo "   feature/regulatory-timeline"
echo "   feature/portfolio-aggregator"
echo ""
echo "📁 Structure:"
echo "   index.html                ← dashboard (open in browser)"
echo "   data/esg_seed_data.json   ← seed data"
echo "   README.md                 ← documentation"
echo ""
echo "🚀 To run locally:"
echo "   python3 -m http.server 3000"
echo "   open http://localhost:3000"
echo ""
echo "🔗 To push to GitHub:"
echo "   git remote add origin https://github.com/YOUR_USERNAME/esg-intelligence-dashboard.git"
echo "   git push -u origin main"
