#!/bin/bash

# Drasken Dashboard - Build Commands
# Use these commands to build the app for production

echo "========================================"
echo "📦 Drasken Dashboard - Build Commands"
echo "========================================"
echo ""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get dependencies first
echo -e "${YELLOW}Getting dependencies...${NC}"
flutter pub get
echo -e "${GREEN}✅ Dependencies fetched${NC}"
echo ""

# Clean before building
echo -e "${YELLOW}Cleaning project...${NC}"
flutter clean
echo -e "${GREEN}✅ Project cleaned${NC}"
echo ""

echo "Select build option:"
echo "1. Build APK (Debug)"
echo "2. Build APK (Release)"
echo "3. Build App Bundle (Google Play)"
echo "4. Build Multiple APKs (Split by ABI)"
echo "5. Build All (APK Debug + APK Release)"
echo ""
read -p "Enter option (1-5): " option

case $option in
    1)
        echo -e "${YELLOW}Building APK (Debug)...${NC}"
        flutter build apk --debug
        echo -e "${GREEN}✅ APK built successfully!${NC}"
        echo "Output: build/app/outputs/flutter-apk/app-debug.apk"
        ;;
    2)
        echo -e "${YELLOW}Building APK (Release)...${NC}"
        flutter build apk --release
        echo -e "${GREEN}✅ APK built successfully!${NC}"
        echo "Output: build/app/outputs/flutter-apk/app-release.apk"
        ;;
    3)
        echo -e "${YELLOW}Building App Bundle (Release)...${NC}"
        flutter build appbundle --release
        echo -e "${GREEN}✅ App Bundle built successfully!${NC}"
        echo "Output: build/app/outputs/bundle/release/app-release.aab"
        ;;
    4)
        echo -e "${YELLOW}Building multiple APKs (Split by ABI)...${NC}"
        flutter build apk --release --split-per-abi
        echo -e "${GREEN}✅ APKs built successfully!${NC}"
        echo "Outputs:"
        echo "  - build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk"
        echo "  - build/app/outputs/flutter-apk/app-arm64-v8a-release.apk"
        echo "  - build/app/outputs/flutter-apk/app-x86_64-release.apk"
        ;;
    5)
        echo -e "${YELLOW}Building APK (Debug)...${NC}"
        flutter build apk --debug
        echo -e "${GREEN}✅ Debug APK built!${NC}"
        echo ""
        echo -e "${YELLOW}Building APK (Release)...${NC}"
        flutter build apk --release
        echo -e "${GREEN}✅ Release APK built!${NC}"
        echo "Outputs:"
        echo "  - build/app/outputs/flutter-apk/app-debug.apk"
        echo "  - build/app/outputs/flutter-apk/app-release.apk"
        ;;
    *)
        echo -e "${RED}Invalid option!${NC}"
        exit 1
        ;;
esac

echo ""
echo "========================================"
echo -e "${GREEN}Build completed!${NC}"
echo "========================================"
