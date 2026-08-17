# Network Discovery Tool


A lightweight Bash script for discovering basic Linux network information and performing simple connectivity checks.


## Features


- Current user and hostname
- Active network interface
- IPv4 address and prefix
- Network/subnet
- MAC address
- Broadcast address
- Default gateway
- DNS server
- Gateway connectivity check
- Internet connectivity check
- Colored terminal output


## Tools Used


- Bash
- iproute2
- awk
- resolvectl
- ping
- hostname
- whoami


## Tested Environment


- Ubuntu 24.04.3 LTS
- VMware virtual machine


## Run


```bash
# Make the script executable
chmod +x Scripts/network-discovery.sh

# Run the discovery script
./Scripts/network-discovery.sh
```

## Example Output


```text
==========================================
           NETWORK DISCOVERY
==========================================

[+] System Info:
    User:             <your-username>
    Hostname:         linux-lab-vm

[+] Network Details:
    Interface:        eth0
    IP Address:       192.168.1.X/24
    Subnet/Network:   192.168.1.0/24
    MAC Address:      XX:XX:XX:XX:XX:XX
    Broadcast:        192.168.1.255
    Default Gateway:  192.168.1.1
    DNS Server:       1.1.1.1

[+] Connectivity Checks:
    Gateway Check:   [ OK ]
    Internet Check:  [ OK ]

===========================================
```


## Bash Concepts Applied

- Variables
- Command substitution
- Conditional statements
- Exit status
- Output redirection
- Text processing with `awk`
- ANSI terminal colors

## Future Improvements

- Add optional logging
- Add export formats such as JSON
- Improve portability across Linux distributions
- Add command-line options
