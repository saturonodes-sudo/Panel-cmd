#!/bin/bash

# Colors
BLUE="\033[1;34m"
CYAN="\033[1;36m"
GREEN="\033[1;32m"
RED="\033[1;31m"
YELLOW="\033[1;33m"
RESET="\033[0m"

clear

# Big Banner
echo -e "${BLUE}"
echo "███████╗ █████╗ ████████╗██╗   ██╗██████╗  ██████╗ "
echo "██╔════╝██╔══██╗╚══██╔══╝██║   ██║██╔══██╗██╔═══██╗"
echo "███████╗███████║   ██║   ██║   ██║██████╔╝██║   ██║"
echo "╚════██║██╔══██║   ██║   ██║   ██║██╔══██╗██║   ██║"
echo "███████║██║  ██║   ██║   ╚██████╔╝██║  ██║╚██████╔╝"
echo "╚══════╝╚═╝  ╚═╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ "
echo "              SATURO NODES PANEL"
echo -e "${RESET}"

sleep 1

# Main Menu
main_menu() {
echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════╗"
echo "║              SATURO NODES MENU                ║"
echo "╠═══════════════════════════════════════════════╣"
echo "║ 1) Install All Basic Commands                 ║"
echo "║ 2) Pterodactyl Control Center                ║"
echo "║ 3) Install Wings (Node)                      ║"
echo "║ 4) System Info (Neofetch)                    ║"
echo "║ 5) Clean VPS (Auto Clean Junk)               ║"
echo "║ 6) Exit                                      ║"
echo "╚═══════════════════════════════════════════════╝"
echo -ne "${YELLOW}Select Option → ${RESET}"
read opt

case $opt in
1) install_cmds ;;
2) ptero_menu ;;
3) install_wings ;;
4) system_info ;;
5) clean_vps ;;
6) exit ;;
*) main_menu ;;
esac
}

# Option 1: Install Commands
install_cmds() {
echo -e "${GREEN}Installing all tools...${RESET}"

sudo su <<EOF
apt update -y
apt upgrade -y
apt install curl -y
apt install wget -y
apt install git -y
apt install neofetch -y
apt install unzip -y
apt install zip -y
apt install nano -y
apt install htop -y
apt install python3 -y
apt install nodejs -y
apt install npm -y
apt install software-properties-common -y
EOF

echo -e "${GREEN}All tools installed successfully!${RESET}"
sleep 2
main_menu
}

# Option 2: Pterodactyl Menu
ptero_menu() {
clear
echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════╗"
echo "║        🐲 PTERODACTYL CONTROL CENTER          ║"
echo "╠═══════════════════════════════════════════════╣"
echo "║ 1) Install Panel                             ║"
echo "║ 2) Create Panel User                         ║"
echo "║ 3) Update Panel                              ║"
echo "║ 4) Uninstall Panel                           ║"
echo "║ 5) Back                                      ║"
echo "╚═══════════════════════════════════════════════╝"
echo -ne "${YELLOW}Select Option → ${RESET}"
read ptero

case $ptero in
1) install_panel ;;
2) create_user ;;
3) update_panel ;;
4) uninstall_panel ;;
5) main_menu ;;
*) ptero_menu ;;
esac
}

# Install Panel
install_panel() {
read -p "Enter Domain (example.com): " domain
read -p "Admin Email: " email
read -p "Username: " user
read -p "First Name: " fname
read -p "Last Name: " lname
read -p "Password: " pass

echo -e "${GREEN}Installing Pterodactyl Panel...${RESET}"

bash <(curl -s https://pterodactyl-installer.se)

sleep 2
ptero_menu
}

# Create User
create_user() {
echo -e "${GREEN}Creating panel user...${RESET}"

cd /var/www/pterodactyl || exit
php artisan p:user:make

sleep 2
ptero_menu
}

# Update Panel
update_panel() {
echo -e "${GREEN}Updating Panel...${RESET}"

cd /var/www/pterodactyl || exit
php artisan down
git pull
composer install --no-dev --optimize-autoloader
php artisan migrate --seed --force
php artisan up

sleep 2
ptero_menu
}

# Uninstall Panel
uninstall_panel() {
echo -e "${RED}Removing panel...${RESET}"
rm -rf /var/www/pterodactyl
echo "Panel removed!"

sleep 2
ptero_menu
}

# Option 3: Wings Install
install_wings() {
echo -e "${GREEN}Installing Wings...${RESET}"

read -p "Panel URL: " url
read -p "Node UUID: " uuid
read -p "Token ID: " token_id
read -p "Token: " token

bash <(curl -s https://pterodactyl-installer.se)

sudo wings --debug &
sudo systemctl enable wings
sudo systemctl start wings

echo -e "${GREEN}Wings installed & running!${RESET}"
sleep 2
main_menu
}

# Option 4: System Info
system_info() {
neofetch
sleep 3
main_menu
}

# Option 5: Clean VPS
clean_vps() {
echo -e "${YELLOW}Cleaning system...${RESET}"
apt autoremove -y
apt autoclean -y
echo "Clean done!"
sleep 2
main_menu
}

# Start
main_menu
