#!/bin/bash



echo "[+] Updating system..."

sudo apt update



echo "[+] Installing packages..."

sudo apt install -y nginx ufw fail2ban



echo "[+] Configuring firewall..."

sudo ufw default deny incoming

sudo ufw default allow outgoing

sudo ufw allow 22/tcp

sudo ufw allow 80/tcp

sudo ufw --force enable



echo "[+] Creating demo web page..."

echo "Secure Web Server - Defence in Depth Demo" | sudo tee /var/www/html/index.html



echo "[+] Enabling services..."

sudo systemctl enable nginx

sudo systemctl enable fail2ban



echo "[+] Setup complete!"
