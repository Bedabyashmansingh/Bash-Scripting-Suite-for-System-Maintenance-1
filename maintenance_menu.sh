#!/bin/bash
# Script: maintenance_menu.sh
# Description: Menu-based system maintenance suite

while true; do
    echo "==============================="
    echo "     System Maintenance Suite"
    echo "==============================="
    echo "1. Run Backup"
    echo "2. Update System"
    echo "3. Monitor Logs"
    echo "4. Exit"
    echo "-------------------------------"
    read -p "Enter choice (1-4): " choice

    case $choice in
        1) bash backup.sh ;;
        2) bash update.sh ;;
        3) bash log_monitor.sh ;;
        4) echo "Exiting..."; break ;;
        *) echo "Invalid option!" ;;
    esac
    echo ""
done
