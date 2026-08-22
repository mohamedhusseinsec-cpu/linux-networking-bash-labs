# Linux Networking Bash Labs

## Mission 1: Network Discovery

A lightweight Bash script for discovering basic Linux network information and performing simple connectivity checks.

### Features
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

### Tools Used
- Bash
- iproute2
- awk
- resolvectl
- ping
- hostname
- whoami

### Tested Environment
- Ubuntu 24.04.3 LTS
- VMware virtual machine

### Run
```bash
# Make the script executable
chmod +x network-discover.sh
# Run the discovery script
./network-discover.sh
```

### Example Output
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

### Bash Concepts Applied
- Variables
- Command substitution
- Conditional statements
- Exit status
- Output redirection
- Text processing with `awk`
- ANSI terminal colors

### Future Improvements
- Add optional logging
- Add export formats such as JSON
- Improve portability across Linux distributions
- Add command-line options

---

## Mission 2: SSH Server Health Check

### Why
Manually checking SSH status (service, port, config, key setup) every time is repetitive and easy to forget a step. This script consolidates all the checks any engineer would need before trusting an SSH connection, into a single command with clear pass/fail output.

### Features
- **SSH Service Check** — verifies the SSH service is active; if not, attempts to start it automatically and re-checks.
- **Port 22 Listening Check** — confirms SSH is actually listening on port 22, not just "active" in name.
- **SSH Config Validation** — validates `/etc/ssh/sshd_config` syntax using `sshd -t`, catching config errors before they cause connection failures.
- **authorized_keys Check** — verifies the file exists **and** is non-empty (a file can exist but be empty, which silently breaks key-based auth), plus confirms permissions are exactly `600`.
- **Exit Code** — returns `0` if all checks pass, `1` if any check fails, making the script usable in automation (cron, monitoring) later.

### Tools Used
`systemctl`, `ss`, `sshd -t`, `stat`, Bash functions, ANSI colors

### Run
```bash
chmod +x SSH.sh
./SSH.sh
```

### Example Output
```text
SSH Service: [ OK ]
SSH Port 22 Listening: [ OK ]
SSH Config Valid: [ OK ]
SSH authorized_keys: [ OK ]
Permissions is 600: [ OK ]
-----------------------------------
ALL CHECKS PASSED PERFECTLY!
```

### Note on sudo
The script requests `sudo` for starting the service and validating the config — this is intentional, not a bug. A script touching system-level services should require explicit authorization rather than running silently.

### Bash Concepts Applied
- Functions
- Exit status
- Conditional logic
- Nested `if`
- Service management
- File test operators (`-f`, `-s`)
- `stat` for permission checks
