#!/data/data/com.termux/files/usr/bin/bash

echo "กำลังเริ่มติดตั้งสิ่งที่จำเป็น"
sleep 3

pkg update -y
pkg upgrade -y

pkg install -y wget python

pip install user-agents
pip install pyyaml ua-parser

wget https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-arm64

mv cloudflared-linux-arm64 cloudflared
chmod +x cloudflared

mv cloudflared $PREFIX/bin/

echo ""
echo "ติดตั้งเสร็จแล้ว"
echo "ทดสอบด้วยคำสั่ง:"
echo "cloudflared --version"
