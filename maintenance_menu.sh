#!/bin/bash
# maintenance_menu.sh - Menu-driven interface for maintenance scripts

while true; do
    echo "==============================="
    echo " 🧰 SYSTEM MAINTENANCE MENU "
    echo "==============================="
    echo "1️⃣  Backup Documents"
    echo "2️⃣  Update and Clean System"
    echo "3️⃣  Monitor Logs"
    echo "4️⃣  Exit"
    echo "-------------------------------"
    read -p "Choose an option (1-4): " choice

    case $choice in
        1) bash backup.sh ;;
        2) bash update_cleanup.sh ;;
        3) bash log_monitor.sh ;;
        4) echo "👋 Exiting..."; exit 0 ;;
        *) echo "❌ Invalid choice, try again." ;;
    esac
    echo ""
done
