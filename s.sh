#!/bin/bash

echo "กําลังเริ่มติดตั้งสิ่งที่จําเป็น"
echo "ถ้าขึ้นให้ใส่รหัสให้ใส่คําว่าkali"

sleep 3 

sudo apt update
sudo apt install wget
sudo apt install python3-pip
sudo apt install fonts-thai-tlwg
pip install user-agents --break-system-packages
pip install pyyaml ua-parser --break-system-packages
wget https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-arm64
sudo mv cloudflared-linux-arm64 /usr/local/bin/cloudflared
sudo chmod +x /usr/local/bin/cloudflared

echo ""
echo "ติดตั้งเสร็จแล้ว"
echo "ทดสอบด้วยคำสั่ง:"
echo "cloudflared --version"
