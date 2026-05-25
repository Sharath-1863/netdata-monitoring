#! /bin/bash

echo "Updating the packages..."
sudo apt update -y

echo "Installing dependencies.."
sudo apt install curl wget stress -y

echo "Downloading Netdata Installer .."
wget -O /tmp/netdata-kickstart.sh https://get.netdata.cloud/kickstart.sh

chmod +x /tmp/netdata-kickstart.sh


echo "Installing Netdata..."
sudo /tmp/netdata-kickstart.sh

echo "Ensuring health monitoring is enabled..."

if ! grep -q "\[health\]" /etc/netdata/netdata.conf; then
sudo bash -c 'cat >> /etc/netdata/netdata.conf <<EOF

[health]
    enabled = yes
EOF'
fi

sudo systemctl restart netdata

echo "Netdata setup completed"
echo "Open http://localhost:19999"

