#!/bin/bash
# setup_nginx.sh
# Automates the installation of Nginx and generation of SSL certificates for your VM

VM_IP="10.184.49.243"

echo "====================================="
echo "Starting Nginx & SSL Setup for $VM_IP"
echo "====================================="

echo "[1/4] Updating packages and installing Nginx..."
sudo apt-get update -y
sudo apt-get install -y nginx openssl

echo "[2/4] Generating self-signed SSL certificate..."
sudo mkdir -p /etc/nginx/ssl
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/nginx-selfsigned.key \
  -out /etc/nginx/ssl/nginx-selfsigned.crt \
  -subj "/C=US/ST=State/L=City/O=Organization/CN=$VM_IP" 2>/dev/null

echo "[3/4] Creating Nginx configuration..."
sudo bash -c "cat > /etc/nginx/sites-available/ecap-vc << 'EOF'
server {
    listen 443 ssl;
    server_name $VM_IP;
    ssl_certificate /etc/nginx/ssl/nginx-selfsigned.crt;
    ssl_certificate_key /etc/nginx/ssl/nginx-selfsigned.key;
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
server {
    listen 4443 ssl;
    server_name $VM_IP;
    ssl_certificate /etc/nginx/ssl/nginx-selfsigned.crt;
    ssl_certificate_key /etc/nginx/ssl/nginx-selfsigned.key;
    location / {
        proxy_pass http://localhost:7880;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection \"upgrade\";
        proxy_read_timeout 86400;
    }
}
EOF"

echo "[4/4] Enabling configuration and restarting Nginx..."
sudo ln -sf /etc/nginx/sites-available/ecap-vc /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo systemctl restart nginx

echo "====================================="
echo "✅ Setup Complete!"
echo "Your secure routing is now active."
echo "====================================="
