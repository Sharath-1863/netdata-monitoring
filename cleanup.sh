#!/bin/bash

echo "Stopping Netdata..."

sudo systemctl stop netdata

echo "Removing Netdata..."

sudo bash /usr/libexec/netdata/netdata-uninstaller.sh --force

sudo rm -rf /etc/netdata

echo "Cleanup completed"
