#!/bin/bash
set -e

useradd -m ${FTP_USER} || true
FTP_PASS=$(cat "$FTP_PASS_FILE")
echo "${FTP_USER}:${FTP_PASS}" | chpasswd

chown -R ${FTP_USER}:${FTP_USER} /home/${FTP_USER}

/usr/sbin/vsftpd /etc/vsftpd.conf &
pid="$!"

term_handler() {
    kill -TERM "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
    exit 0
}

trap term_handler TERM INT
wait "$pid"
