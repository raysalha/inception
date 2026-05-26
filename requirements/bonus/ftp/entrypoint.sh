#!/bin/bash
set -e

# Create FTP user
useradd -m ${FTP_USER} || true
FTP_PASS=$(cat "$FTP_PASS_FILE")
echo "${FTP_USER}:${FTP_PASS}" | chpasswd

# Ensure ownership of WordPress files
chown -R ${FTP_USER}:${FTP_USER} /home/${FTP_USER}

exec /usr/sbin/vsftpd /etc/vsftpd.conf
