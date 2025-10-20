#!/bin/bash
# 🧠 Image Analysis Tool - Termux / Kali
clear
# === Color Codes ===
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# === Banner ===
echo -e "${YELLOW}"
echo " ### #     #    #     #####  #######       ### #     # ####### ####### "
echo "  #  ##   ##   # #   #     # #              #  ##    # #       #     # "
echo "  #  # # # #  #   #  #       #              #  # #   # #       #     # "
echo "  #  #  #  # #     # #  #### #####   #####  #  #  #  # #####   #     # "
echo "  #  #     # ####### #     # #              #  #   # # #       #     # "
echo "  #  #     # #     # #     # #              #  #    ## #       #     # "
echo " ### #     # #     #  #####  #######       ### #     # #       ####### "
echo -e "${NC}"
echo "==============================="
echo "🌐SARPATH IMAGE INFORMATION EXTRACTER🌐"
echo "==============================="
echo

read -p "📝 Enter image path: " img

if [ ! -f "$img" ]; then
    echo "❌ Image not found."
    exit 1
fi

echo
echo "🔍 Extracting all EXIF metadata..."
echo "----------------------------------"
exiftool "$img"
echo

# Check for GPS info inside EXIF
echo "🌍 Checking for GPS coordinates..."
lat=$(exiftool "$img" | grep -i "GPS Latitude" | awk -F': ' '{print $2}')
lon=$(exiftool "$img" | grep -i "GPS Longitude" | awk -F': ' '{print $2}')

if [ -n "$lat" ] && [ -n "$lon" ]; then
    echo "✅ GPS location found:"
    echo "Latitude: $lat"
    echo "Longitude: $lon"
    google_maps_link="https://www.google.com/maps?q=$lat,$lon"
    echo "🌐 Google Maps: $google_maps_link"
else
    echo "❌ No GPS data found in this image."
    google_maps_link=""
fi

echo
echo "📝 Extracting text from image (OCR)..."
echo "-------------------------------------"
ocr_text=$(tesseract "$img" stdout 2>/dev/null)
echo "$ocr_text"
echo
echo "✅ Analysis complete."

echo
echo "🌐 Reverse image search (manual):"
echo "   - https://images.google.com"
echo "   - https://tineye.com"
echo

exit 0
