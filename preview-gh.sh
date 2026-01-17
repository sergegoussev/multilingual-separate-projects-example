#!/bin/bash
## Script to preview the site locally - which is difficult for 
## multilingual sites as there is multiple renders

echo "🧹 Cleaning up old builds..."
rm -rf _site

echo "Rendering English..."
cd en
quarto render
cd ..

echo "Rendering French..."
cd fr
quarto render
cd ..

echo "render Root... "
cd common
quarto render index.qmd --output-dir ../_site/
quarto render 404.qmd --output-dir ../_site/
cd ..

echo "✅ Build Complete!"
echo "🚀 Serving site at http://localhost:8000/"
echo "   (Press Ctrl+C to stop)"

# Serve from the PARENT of the repo folder to simulate the path
python -m http.server 8000 --directory _site/