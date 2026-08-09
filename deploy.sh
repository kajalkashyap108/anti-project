#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status
set -e

echo "Starting build process for the Angular Portfolio..."

# Install dependencies if node_modules is missing
if [ ! -d "node_modules" ]; then
  echo "Installing dependencies..."
  npm install
fi

# Build for production
echo "Building the application..."
npm run build -- --configuration production

echo "Build successful! The artifacts are in the dist/anti-project directory."
echo "You can now deploy the dist/anti-project folder to your preferred hosting platform (GitHub Pages, Vercel, Netlify, etc)."

# Optional: If you want to deploy to GitHub pages, uncomment the following line:
# npx -y angular-cli-ghpages --dir=dist/anti-project
