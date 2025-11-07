#!/bin/bash
# Bootstrap Script for Ubuntu

# Update system
apt update -y && apt upgrade -y

# Install essential packages
apt install -y git wget unzip curl vim

# Install Apache Web Server
apt install -y apache2
systemctl enable apache2
systemctl start apache2

# Create a simple web page
echo "<h1>Welcome to Ubuntu Server - $(hostname)</h1>" > /var/www/html/index.html

# Install and start CloudWatch Agent (optional)
snap install amazon-cloudwatch-agent --classic || true

# Example: Create a log file
echo "Bootstrap completed successfully at $(date)" >> /var/log/bootstrap.log
