# Automated Server Setup Script

# Overview

This project provides a Bash-based automation script to prepare a fresh Linux server for development. The script installs commonly used tools and performs basic system configuration so that a new server can be ready for use quickly and consistently.

Instead of manually installing and configuring tools each time a server is created, this script automates the process and ensures a reproducible setup.

# Features

- Automatic system update and upgrade

- Installation of essential development tools

- Optional installation of common DevOps utilities

- Firewall configuration using UFW

- Logging of setup operations

# Tools Installed

Depending on the options provided, the script can install the following tools:

- Git – Version control system

- Docker – Container platform

- Node.js – JavaScript runtime

- Python 3 and pip – Programming language and package manager

- kubectl – Kubernetes command-line tool

# Usage

Make the script executable:

- chmod +x auto_server.sh

Run the script with desired installation options:

- sudo ./auto_server.sh --docker --node --python --kubectl

# Logging

The script logs important operations during execution. This helps track installation if any part of the setup fails.

Example log output include:

[INFO] Updating system packages
[INFO] Installing Git
[INFO] Installing Docker
[INFO] Server setup completed successfully

# Author 

Rohit Sunka
