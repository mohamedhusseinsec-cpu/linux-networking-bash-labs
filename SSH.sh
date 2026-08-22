#!/bin/bash

STATUS=0

# Color functions for output
print_success() { echo -e "$1: \033[0;32m[ OK ]\033[0m"; }
print_fail()    { echo -e "$1: \033[0;31m[ FAIL ]\033[0m"; STATUS=1; }

# 1. SSH Service Status Check & Auto-Start
if systemctl is-active --quiet ssh; then
    print_success "SSH Service"
else
    echo "SSH is not active. Attempting to start SSH service..."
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
if sudo sshd -t 2>/dev/null; then
    print_success "SSH Config Valid"
else
    print_fail "SSH Config Valid"
fi

# 4. SSH authorized_keys Existence & Permissions Check
key_file="$HOME/.ssh/authorized_keys"

if [ -f "$key_file" ] && [ -s "$key_file" ]; then
    print_success "SSH authorized_keys"
    
    # Check permissions ONLY if file exists
    PERMS=$(stat -c "%a" "$key_file")
    if [ "$PERMS" = "600" ]; then
        print_success "Permissions is 600"
    else
        print_fail "Permissions is $PERMS (Should be 600)"
    fi
else
    print_fail "SSH authorized_keys Missing or Empty"
fi

echo "-----------------------------------"
if [ "$STATUS" -eq 0 ]; then
    echo -e "\033[0;32mALL CHECKS PASSED PERFECTLY!\033[0m"
else
    echo -e "\033[0;31mSOME CHECKS FAILED! PLEASE CHECK ABOVE.\033[0m"
fi

exit "$STATUS"

