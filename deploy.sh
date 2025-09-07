#!/bin/bash

# -------------------------
# CONFIGURATION
# -------------------------
VPS_USER="rizqidoet"
VPS_HOST="103.139.192.175"
VPS_FE_PATH="/var/www/rizqifadila.com"
VPS_BRIDGE_PATH="~/transfer-file"
VPS_FILENAME="fe-web-portofolio"

# Local paths (Windows Git Bash/WSL format)
LOCAL_PROJECT="/c/Users/Enigmacamp/GAWEAN/CODING/VUE/web-portofolio"
LOCAL_BRIDGE="/c/Users/Enigmacamp/transfer-file"
ZIP_PATH="$LOCAL_BRIDGE/$VPS_FILENAME.zip"
WIN_ZIP_PATH="C:\\Users\\Enigmacamp\\transfer-file\\fe-web-portofolio.zip"

# -------------------------
# BUILD NUXT
# -------------------------
echo "🚀 Building Nuxt..."
cd "$LOCAL_PROJECT" || exit
npm install
npx nuxi generate

# -------------------------
# ZIP BUILD RESULT
# -------------------------
echo "🗜️ Zipping build..."
rm -f "$ZIP_PATH"   # hapus zip lama di local bridge
cd .output/public || exit
# pakai PowerShell Compress-Archive
powershell -Command "Compress-Archive -Path * -DestinationPath '$WIN_ZIP_PATH' -Force"
cd ../../

# -------------------------
# UPLOAD TO VPS
# -------------------------
echo "📤 Uploading to VPS..."
scp "$ZIP_PATH" $VPS_USER@$VPS_HOST:$VPS_BRIDGE_PATH/

# -------------------------
# DEPLOY ON VPS
# -------------------------
echo "⚡ Deploying on VPS..."
ssh $VPS_USER@$VPS_HOST << EOF
# Hapus folder web lama
sudo rm -rf $VPS_FE_PATH/*

# Unzip file terbaru
sudo unzip -o $VPS_BRIDGE_PATH/$VPS_FILENAME.zip -d $VPS_FE_PATH

# Set permission
sudo chown -R www-data:www-data $VPS_FE_PATH
sudo chmod -R 755 $VPS_FE_PATH

# Reload Nginx
sudo systemctl reload nginx
EOF

echo "✅ Deployment finished!"
