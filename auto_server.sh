#!/bin/bash

LOGFILE="setup.log"

# ---------- Logging Function ----------
log() {
    echo "[INFO] $1"
    echo "[INFO] $1" >> $LOGFILE
}

error_exit() {
    echo "[ERROR] $1"
    echo "[ERROR] $1" >> $LOGFILE
    exit 1
}

# ---------- Check Root ----------
if [[ $EUID -ne 0 ]]; then
   error_exit "Please run this script as root or with sudo"
fi

# ---------- Update System ----------
update_system() {
    log "Updating system packages..."
    apt update -y && apt upgrade -y || error_exit "System update failed"
}

# ---------- Install Git ----------
install_git() {
    log "Installing Git..."
    apt install git -y || error_exit "Git installation failed"
}

# ---------- Install Docker ----------
install_docker() {

    log "Installing Docker..."

    apt update
    apt install docker.io -y

    systemctl start docker
    systemctl enable docker

    log "Adding user to docker group..."
    usermod -aG docker $SUDO_USER
w
    log "Docker installation complete"
}

# ---------- Install Node ----------
install_node() {

    log "Installing Node.js..."

    curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -

    apt install -y nodejs || error_exit "Node installation failed"
}

# ---------- Install Python ----------
install_python() {

    log "Installing Python..."

    apt install -y python3 python3-pip || error_exit "Python installation failed"
}

# ---------- Install Kubectl ----------
install_kubectl() {

    log "Installing kubectl..."

    curl -LO "https://dl.k8s.io/release/$(curl -L -s \
    https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

    install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

    rm kubectl

    log "kubectl installed"
}

# ---------- Setup Firewall ----------
setup_firewall() {

    log "Configuring UFW firewall..."

    apt install ufw -y

    ufw allow OpenSSH
    ufw allow 80
    ufw allow 443

    ufw --force enable

    log "Firewall configured"
}

# ---------- Parse Arguments ----------
for arg in "$@"
do
    case $arg in
        --docker)
        DOCKER=true
        ;;
        --node)
        NODE=true
        ;;
        --python)
        PYTHON=true
        ;;
        --kubectl)
        KUBECTL=true
        ;;
        *)
        echo "Unknown option $arg"
        ;;
    esac
done


log "Starting server setup..."

update_system
install_git
setup_firewall

if [[ $DOCKER == true ]]; then
    install_docker
fi

if [[ $NODE == true ]]; then
    install_node
fi

if [[ $PYTHON == true ]]; then
    install_python
fi

if [[ $KUBECTL == true ]]; then
    install_kubectl
fi

log "Server setup completed successfully!"
