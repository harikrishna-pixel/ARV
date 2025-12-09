#!/bin/bash

echo "🚀 Starting deployment to Firebase..."

# Step 1: Clean previous builds
echo "🧹 Cleaning previous builds..."
flutter clean

# Step 2: Get dependencies
echo "📦 Getting dependencies..."
flutter pub get

# Step 3: Build web app
echo "🔨 Building Flutter web app..."
flutter build web --release

# Step 4: Deploy to Firebase
echo "☁️  Deploying to Firebase Hosting..."
firebase deploy --only hosting

echo "✅ Deployment complete!"
echo "🌐 Your website is now live!"

