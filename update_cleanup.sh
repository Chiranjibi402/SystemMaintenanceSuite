#!/bin/bash
# update_cleanup.sh - Updates system packages and cleans up

echo "🔄 Updating system packages..."
sudo apt update && sudo apt upgrade -y

echo "🧹 Cleaning up unnecessary files..."
sudo apt autoremove -y
sudo apt clean

echo "✅ System updated and cleaned successfully!"
