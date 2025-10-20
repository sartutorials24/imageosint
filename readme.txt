# ALL COMMAND
#Debian/Ubuntu/Termux
sudo apt update
sudo apt install -y tesseract-ocr exiftool
# pip deps
python -m pip install -r requirements.txt
# Run Tool
chmod +x image.sh
./image.sh

#OR
bash image.sh