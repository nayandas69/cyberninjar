#!/bin/bash

TOOL_NAME="cyberninjar"
INSTALL_DIR="/usr/bin"
SCRIPT_NAME="cyberninjar.pl"
SCRIPT_PATH="$(pwd)/$SCRIPT_NAME"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

check_root() {
    if [[ $EUID -ne 0 ]]; then
        echo -e "${RED}[!] You must run this script as root.${NC}"
        exit 1
    fi
}

check_perl() {
    if ! command -v perl &> /dev/null; then
        echo -e "${GREEN}[*] Installing Perl...${NC}"
        apt-get install perl -y
    fi
}

install_dependencies() {
    echo -e "${GREEN}[*] Checking and installing dependencies...${NC}"
    apt-get update
    for pkg in curl wget libwww-perl libjson-perl libdigest-md5-perl liblwp-protocol-https-perl libnet-whois-raw-perl; do
        if ! dpkg -s "$pkg" &> /dev/null; then
            echo -e "${GREEN}[*] Installing $pkg...${NC}"
            apt-get install "$pkg" -y
        else
            echo -e "${GREEN}[+] $pkg already installed.${NC}"
        fi
    done
}

install_tool() {
    if [[ -f "$SCRIPT_PATH" ]]; then
        cp "$SCRIPT_PATH" "$INSTALL_DIR/$TOOL_NAME"
        chmod +x "$INSTALL_DIR/$TOOL_NAME"
        echo -e "${GREEN}[+] Tool installed successfully. Use it with: ${TOOL_NAME}${NC}"
    else
        echo -e "${RED}[!] Error: $SCRIPT_NAME not found in current directory.${NC}"
        exit 1
    fi
}

uninstall_tool() {
    if [[ -f "$INSTALL_DIR/$TOOL_NAME" ]]; then
        rm -f "$INSTALL_DIR/$TOOL_NAME"
        echo -e "${GREEN}[+] Tool uninstalled successfully.${NC}"
    else
        echo -e "${RED}[!] Tool not found in $INSTALL_DIR.${NC}"
    fi
}

show_menu() {
    echo -e "\n====== CyberNinjar Installer ======"
    echo "1) Install CyberNinjar"
    echo "2) Uninstall CyberNinjar"
    echo "3) Exit"
    echo "==================================="
    read -p "Select an option [1-3]: " choice
    case "$choice" in
        1)
            check_root
            check_perl
            install_dependencies
            install_tool
            ;;
        2)
            check_root
            uninstall_tool
            ;;
        3)
            echo "Goodbye!"
            exit 0
            ;;
        *)
            echo -e "${RED}[!] Invalid option.${NC}"
            show_menu
            ;;
    esac
}

show_menu
