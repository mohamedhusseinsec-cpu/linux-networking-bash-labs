#!/bin/bash

# Color functions for output
print_success() { echo -e "$1: \033[0;32m[ OK ]\033[0m"; }
print_fail()    { echo -e "$1: \033[0;31m[ FAIL ]\033[0m"; }

# 1. SSH Service Status Check & Auto-Start
if systemctl is-active --quiet ssh; then
    print_success "SSH Service"
else
    print_fail "SSH Service"
    echo "SSH is not active. Starting SSH service..."
    sudo systemctl start ssh
    
    # Re-check after start attempt
    if systemctl is-active --quiet ssh; then
        print_success "SSH Service (Started successfully)"
    else
        print_fail "SSH Service (Failed to start)"
    fi
fi

# 2. SSH Port 22 Listening Check
if ss -tulpn | grep -q ":22 "; then
    print_success "SSH Port 22 Listening"
else
    print_fail "SSH Port 22 Listening"
fi

# 3. SSH Config Valid
if sudo sshd -t 2> /dev/null; then
   print_success "SSH Config Valid"
else
   print_fail "SSH Config Valid"
fi
