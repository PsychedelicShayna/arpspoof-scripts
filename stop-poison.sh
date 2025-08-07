#!/usr/bin/env bash
set -e

IFACE="eth0"
GATEWAY="192.168.1.1"
TARGET="192.168.1.15"

echo "[*] Killing arpspoof sessions..."
tmux kill-session -t arpspoof_target 2>/dev/null || true
tmux kill-session -t arpspoof_gateway 2>/dev/null || true

echo "[*] Disabling IP forwarding..."
echo 0 > /proc/sys/net/ipv4/ip_forward

echo "[*] Restoring ARP tables..."
# Send correct ARP replies to fix cache poisoning
arpspoof -i $IFACE -t $TARGET -r $GATEWAY &
PID1=$!
arpspoof -i $IFACE -t $GATEWAY -r $TARGET &
PID2=$!

# Let them run briefly then kill
sleep 3
kill $PID1 $PID2

echo "[+] ARP tables should be restored."

