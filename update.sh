#!/bin/bash
# Script: update.sh
# Description: Automates system update and cleanup

echo "Updating system..."
sudo apt update -y && sudo apt upgrade -y

echo "Cleaning unnecessary packages..."
sudo apt autoremove -y && sudo apt clean

if [ $? -eq 0 ]; then
    echo "System update and cleanup completed!"
else
    echo "Update failed!"
fi
