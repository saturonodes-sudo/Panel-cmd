#!/bin/bash

# Colors
BLUE="\033[1;34m"
CYAN="\033[1;36m"
GREEN="\033[1;32m"
RED="\033[1;31m"
YELLOW="\033[1;33m"
RESET="\033[0m"

clear

# Banner
echo -e "${BLUE}"
echo "███████╗ █████╗ ████████╗██╗   ██╗██████╗"
echo "██╔════╝██╔══██╗╚══██╔══╝██║   ██║██╔══██╗"
echo "███████╗███████║   ██║   ██║   ██║██████╔╝"
echo "╚════██║██╔══██║   ██║   ██║   ██║██╔══██╗"
echo "███████║██║  ██║   ██║   ╚██████╔╝██║  ██║"
echo "╚══════╝╚═╝  ╚═╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝"
echo "         SATURO MASTER PANEL"
echo -e "${RESET}"

sleep 1

# MAIN MENU
main_menu() {
echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════╗"
echo "║              SATURO MASTER MENU               ║"
echo "╠═══════════════════════════════════════════════╣"
echo "║ 1) Install Basic Tools                       ║"
echo "║ 2) Pterodactyl Control Center                ║"
echo "║ 3) Install Wings                             ║"
echo "║ 4) System Info                               ║"
echo "║ 5) Clean VPS                                 ║"
echo "║ 6) Install Web Hosting Panel (Node.js)       ║"
echo "║ 7) Run Web Panel                             ║"
echo "║ 8) Exit                                      ║"
echo "╚═══════════════════════════════════════════════╝"
echo -ne "${YELLOW}Select Option → ${RESET}"
read opt

case $opt in
1) install_cmds ;;
2) ptero_menu ;;
3) install_wings ;;
4) neofetch ;;
5) clean_vps ;;
6) install_web ;;
7) run_web ;;
8) exit ;;
*) main_menu ;;
esac
}

# INSTALL TOOLS
install_cmds() {
apt update -y
apt install curl wget git neofetch unzip zip nano htop python3 nodejs npm -y
echo -e "${GREEN}Installed ✅${RESET}"
sleep 2
main_menu
}

# PTERO MENU
ptero_menu() {
echo "1) Install Panel"
echo "2) Create User"
echo "3) Update Panel"
echo "4) Delete Panel"
echo "5) Back"
read p

case $p in
1) bash <(curl -s https://pterodactyl-installer.se) ;;
2) cd /var/www/pterodactyl && php artisan p:user:make ;;
3) cd /var/www/pterodactyl && git pull ;;
4) rm -rf /var/www/pterodactyl ;;
5) main_menu ;;
esac
}

# WINGS
install_wings() {
bash <(curl -s https://pterodactyl-installer.se)
systemctl enable wings
systemctl start wings
echo "Wings Installed"
sleep 2
main_menu
}

# CLEAN
clean_vps() {
apt autoremove -y && apt autoclean -y
echo "Cleaned"
sleep 2
main_menu
}

# INSTALL WEB PANEL
install_web() {
echo "Installing Web Panel..."

mkdir -p /root/saturo-web
cd /root/saturo-web

cat > panel.js << 'EOF'
const express = require("express");
const axios = require("axios");

const app = express();
app.use(express.json());

const CONFIG = {
    panel_url: "https://your-panel.com",
    api_key: "PTLC_YOUR_API_KEY",
    egg_id: 1,
    location_id: 1
};

app.get("/", (req, res) => {
    res.send(`
    <h1>Saturo Panel</h1>
    <button onclick="fetch('/create-server',{method:'POST'}).then(r=>r.text()).then(alert)">Create Server</button>
    `);
});

app.post("/create-server", async (req, res) => {
    res.send("Server Created (Demo)");
});

app.listen(3000, () => console.log("Panel running"));
EOF

npm init -y
npm install express axios

echo -e "${GREEN}Web Panel Installed ✅${RESET}"
sleep 2
main_menu
}

# RUN WEB PANEL
run_web() {
cd /root/saturo-web || echo "Install first!"
node panel.js
}

# START
main_menu
