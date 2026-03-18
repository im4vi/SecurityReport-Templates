#!/bin/bash

# =========================
# Colores
# =========================
GREEN="\e[32m"
RED="\e[31m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"
RESET="\e[0m"

# =========================
# Funciones visuales
# =========================
banner() {
    echo -e "${CYAN}"
    echo "======================================"
    echo "   LaTeX Setup Automation (Debian)   "
    echo "======================================"
    echo -e "${RESET}"
}

step() {
    echo -e "\n${BLUE}[+] $1${RESET}"
}

loading() {
    local pid=$1
    local spin='-\|/'
    local i=0
    while kill -0 $pid 2>/dev/null; do
        i=$(( (i+1) %4 ))
        printf "\r${YELLOW}[%c] Procesando...${RESET}" "${spin:$i:1}"
        sleep 0.1
    done
    printf "\r"
}

success() {
    echo -e "${GREEN}[+] $1${RESET}"
}

error() {
    echo -e "${RED}[!] $1${RESET}"
}

# =========================
# Comprobación root
# =========================
if [ "$EUID" -ne 0 ]; then
    error "Ejecuta este script con sudo"
    echo "sudo ./setup.sh"
    exit 1
fi

clear
banner

# Usuario objetivo
USER_HOME="/home/$SUDO_USER"

# =========================
# UPDATE
# =========================
step "Actualizando repositorios..."
apt update > /dev/null 2>&1 &
loading $!
wait $!
[ $? -eq 0 ] && success "Repositorios actualizados" || error "Error en apt update"

# =========================
# INSTALL
# =========================
step "Instalando paquetes LaTeX..."
apt install latexmk zathura texlive-full -y > /dev/null 2>&1 &
loading $!
wait $!
[ $? -eq 0 ] && success "Paquetes instalados" || error "Error instalando paquetes"

# =========================
# ZATHURA DEFAULT
# =========================
step "Configurando Zathura como visor PDF..."
xdg-mime default zathura.desktop application/pdf > /dev/null 2>&1 &
loading $!
wait $!
[ $? -eq 0 ] && success "Zathura configurado" || error "Error configurando Zathura"

# =========================
# CONFIG USER
# =========================
step "Configurando latexmk (usuario)..."
mkdir -p "$USER_HOME/.config/latexmk"
echo '$pdf_previewer = "zathura";' > "$USER_HOME/.config/latexmk/latexmkrc"
chown -R "$SUDO_USER:$SUDO_USER" "$USER_HOME/.config"
[ $? -eq 0 ] && success "Configuración de usuario lista" || error "Error configurando usuario"

# =========================
# CONFIG ROOT
# =========================
step "Configurando latexmk (root)..."
mkdir -p /root/.config/latexmk
echo '$pdf_previewer = "zathura";' > /root/.config/latexmk/latexmkrc
[ $? -eq 0 ] && success "Configuración de root lista" || error "Error configurando root"

# =========================
# FINAL
# =========================
echo -e "\n${GREEN}[+] Instalación completada${RESET}"

echo -e "\n${CYAN}[+] Crear documento:${RESET}"
echo "touch Documento.tex"

echo -e "\n${CYAN}[+] Compilación en tiempo real:${RESET}"
echo "latexmk -pdf Documento.tex -pvc"

echo -e "\n${YELLOW}[!] Uso recomendado:${RESET}"
echo "1. Abre una terminal y ejecuta latexmk"
echo "2. Abre otra y edita el .tex"
echo "El PDF se actualizará automáticamente en tiempo real"
