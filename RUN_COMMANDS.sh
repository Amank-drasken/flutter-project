#!/bin/bash

# Drasken Dashboard - Quick Run Commands
# Use these commands to quickly run and test the app

echo "==================================="
echo "🚀 Drasken Dashboard - Run Commands"
echo "==================================="
echo ""

# 1. Get dependencies
echo "1️⃣ Getting dependencies..."
flutter pub get
echo "✅ Dependencies fetched"
echo ""

# 2. Clean and build
echo "2️⃣ Cleaning project..."
flutter clean
echo "✅ Project cleaned"
echo ""

# 3. Run app in debug mode
echo "3️⃣ Running app in debug mode..."
flutter run
echo ""

# Alternative: Run with specific device
# flutter run -d <device-id>

# Alternative: Run on Android emulator
# flutter emulators --launch Pixel_4_API_30
# flutter run

# Alternative: Run on iOS simulator
# open -a Simulator
# flutter run

echo "==================================="
echo "✅ App started successfully!"
echo "==================================="
