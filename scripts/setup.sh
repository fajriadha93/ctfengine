#!/usr/bin/env bash
set -euo pipefail

echo "[+] Menerapkan aturan isolasi jaringan nftables..."
sudo cp ./firewall/nftables.conf /etc/nftables.conf
sudo nft -f /etc/nftables.conf
sudo systemctl enable nftables

echo "[+] Menyalakan WAF dan Target terisolasi gVisor..."
sudo docker compose up -d

echo "[+] Menghubungkan log WAF ke CrowdSec..."
if [ -d /etc/crowdsec/acquis.d ]; then
    sudo cp ./crowdsec/docker-waf.yaml /etc/crowdsec/acquis.d/docker-waf.yaml
    sudo systemctl restart crowdsec
fi

echo "[✓] CTF Self-Defending Engine aktif di port 8080."
