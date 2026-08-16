#!/bin/bash

# ==========================================
#      NETWORK DISCOVERY TOOL 
# ==========================================

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}==========================================${NC}"
echo -e "${YELLOW}           NETWORK DISCOVERY              ${NC}"
echo -e "${BLUE}==========================================${NC}"

# Fetch network details dynamically
INTERFACE=$(ip route | awk '/^default/ {print $5}')
GATEWAY_IP=$(ip route | awk '/^default/ {print $3}')
INTERNET_IP="8.8.8.8"

IP_ADDRESS=$(ip -4 addr show "$INTERFACE" 2>/dev/null | awk '/inet / {print $2}')
MAC_ADDRESS=$(ip link show "$INTERFACE" 2>/dev/null | awk '/link\/ether/ {print $2}')
NETWORK=$(ip route | awk '$1 ~ /^[0-9]/ {print $1; exit}')
BROADCAST=$(ip -4 addr show "$INTERFACE" 2>/dev/null | awk '/inet / {print $4}')
DNS_SERVER=$(resolvectl dns "$INTERFACE" 2>/dev/null | awk '{print $NF}')

# Print details
echo -e "${YELLOW}[+] System Info:${NC}"
echo "    User:             $USER"
echo "    Hostname:         $(hostname)"
echo ""
echo -e "${YELLOW}[+] Network Details:${NC}"
echo "    Interface:        $INTERFACE"
echo "    IP Address:       $IP_ADDRESS"
echo "    Subnet/Network:   $NETWORK"
echo "    MAC Address:      $MAC_ADDRESS"
echo "    Broadcast:        $BROADCAST"
echo "    Default Gateway:  $GATEWAY_IP"
echo "    DNS Server:       ${DNS_SERVER:-"Not Found"}"
echo ""
echo -e "${YELLOW}[+] Connectivity Checks:${NC}"

# Gateway check
if ping -c 1 -W 2 "$GATEWAY_IP" > /dev/null 2>&1; then
    echo -e "    Gateway Check:   [ ${GREEN}OK${NC} ]"
else
    echo -e "    Gateway Check:   [ ${RED}FAIL${NC} ]"
fi

# Internet check
if ping -c 1 -W 2 "$INTERNET_IP" > /dev/null 2>&1; then
    echo -e "    Internet Check:  [ ${GREEN}OK${NC} ]"
else
    echo -e "    Internet Check:  [ ${RED}FAIL${NC} ]"
fi

echo -e "${BLUE}==========================================${NC}" 
