#!/bin/bash

echo "Welcome to Creepux OS | Version 1.0.011 | For Linux"
echo "==================="

read -p "Would you like to continue with the installation? (Y/N): " option

if [[ "$option" == "Y" ]]; then
    echo "Loading Firmware"
    echo "Making Files"

    mkdir -p main firmware-data
    cd main || { echo "Failed to enter main directory"; read; exit 1; }

    mkdir -p files config
    cd config || { echo "Failed to enter config directory"; read; exit 1; }

    echo "Downloading Config..."
    cd ..
    cd ..
    wget https://raw.githubusercontent.com/SunsetLoom7594/creepux-download-files/main/config.lua
         --show-progress \
    echo "Complete. Downloading important Files..."

    wget https://raw.githubusercontent.com/SunsetLoom7594/creepux-download-files/main/creepux-os-launcher.command
    --show-progress \
    chmod +x creepux-os-launcher.command
    echo "Files Complete!"

elif [[ "$option" == "N" ]]; then
    echo "Canceling download. See you soon!"
    read -p "Press Enter to exit"
    exit 0
else
    echo "Invalid Option"
    read -p "Press Enter to exit"
    exit 1
fi

read -p "Installation finished. Press Enter to exit"


