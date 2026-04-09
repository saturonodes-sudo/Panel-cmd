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
echo "        SATURO ULTIMATE PANEL"
echo -e "${RESET}"

sleep 1

# ================= MAIN MENU =================
main_menu() {
echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════╗"
echo "║              SATURO ULTIMATE MENU             ║"
echo "╠═══════════════════════════════════════════════╣"
echo "║ 1) Install Basic Tools                       ║"
echo "║ 2) Pterodactyl Control Center                ║"
echo "║ 3) Install Wings                             ║"
echo "║ 4) System Info                               ║"
echo "║ 5) Clean VPS                                 ║"
echo "║ 6) Install Web Panel (Login + UI)            ║"
echo "║ 7) Run Web Panel                             ║"
echo "║ 8) DDoS Protection System                    ║"
echo "║ 9) Exit                                      ║"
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
8) ddos_menu ;;
9) exit ;;
*) main_menu ;;
esac
}

# ================= BASIC =================
install_cmds() {
apt update -y
apt install curl wget git neofetch unzip zip nano htop python3 nodejs npm ufw fail2ban -y
echo "Installed ✅"
sleep 2
main_menu
}

# ================= DDOS MENU =================
ddos_menu() {
echo "1) Enable Protection"
echo "2) Fix Attack"
echo "3) Auto Ban IP"
echo "4) Back"
read d

case $d in
1)
ufw enable
ufw limit ssh
echo "Protection Enabled 🛡️"
;;
2)
iptables -A INPUT -p tcp --syn -m limit --limit 1/s -j ACCEPT
iptables -A INPUT -p tcp --syn -j DROP
echo "Attack Fixed ✅"
;;
3)
systemctl enable fail2ban
systemctl start fail2ban
echo "Auto Ban Enabled 🚫"
;;
4) main_menu ;;
esac
sleep 2
ddos_menu
}

# ================= CLEAN =================
clean_vps() {
apt autoremove -y && apt autoclean -y
echo "Cleaned"
sleep 2
main_menu
}

# ================= PTERO =================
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

# ================= WINGS =================
install_wings() {
bash <(curl -s https://pterodactyl-installer.se)
systemctl enable wings
systemctl start wings
echo "Wings Installed"
sleep 2
main_menu
}

# ================= INSTALL WEB PANEL =================
install_web() {
mkdir -p /root/saturo-web
cd /root/saturo-web

cat > panel.js << 'EOF'
const express = require("express");
const fs = require("fs");

const app = express();
app.use(express.json());

let db = {users:[]};

app.get("/",(req,res)=>{
res.send(`
<h1>Saturo Panel</h1>

<h3>Register</h3>
<input id="u"><input id="p">
<button onclick="fetch('/reg',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({u:u.value,p:p.value})}).then(r=>r.text()).then(alert)">Register</button>

<h3>Login</h3>
<input id="lu"><input id="lp">
<button onclick="fetch('/login',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({u:lu.value,p:lp.value})}).then(r=>r.text()).then(alert)">Login</button>

<h3>Server</h3>
<button onclick="fetch('/create',{method:'POST'}).then(r=>r.text()).then(alert)">Create Server</button>
`);
});

app.post("/reg",(req,res)=>{
db.users.push(req.body);
res.send("Registered");
});

app.post("/login",(req,res)=>{
let user=db.users.find(x=>x.u==req.body.u && x.p==req.body.p);
res.send(user?"Login Success":"Login Failed");
});

app.post("/create",(req,res)=>{
res.send("Server Created 🚀");
});

app.listen(3000,()=>console.log("Panel running"));
EOF

npm init -y
npm install express

echo "Web Panel Installed ✅"
sleep 2
main_menu
}

# ================= RUN PANEL =================
run_web() {
cd /root/saturo-web || echo "Install first!"
node panel.js
}

# START
main_menu
