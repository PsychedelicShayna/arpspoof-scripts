#!/usr/bin/env bash
set -e

IFACE="eth0"
TARGET="192.168.1.15"

echo "[*] Sniffing traffic from and to $TARGET on $IFACE..."
echo "[*] Press Ctrl+C to stop."

tcpdump -i "$IFACE" -n host "$TARGET"

