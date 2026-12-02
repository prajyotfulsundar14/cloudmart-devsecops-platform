#!/usr/bin/env bash

# CloudMart Technologies
# DEVOPS-001: Read-only workstation baseline audit

set -Eeuo pipefail

section() {
    printf '\n========== %s ==========\n' "$1"
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

section "AUDIT METADATA"
printf 'Timestamp: '
date -Is
printf 'Audit user: %s\n' "$(id -un)"
printf 'Architecture: %s\n' "$(uname -m)"

section "OPERATING SYSTEM"
if [[ -r /etc/os-release ]]; then
    . /etc/os-release
    printf 'Distribution: %s\n' "${PRETTY_NAME:-Unknown}"
    printf 'OS ID: %s\n' "${ID:-Unknown}"
    printf 'Version: %s\n' "${VERSION_ID:-Unknown}"
fi
printf 'Kernel: %s\n' "$(uname -r)"

section "CPU AND MEMORY"
if command_exists lscpu; then
    lscpu | awk -F: '
        /Model name/ {gsub(/^[ \t]+/, "", $2); print "CPU: " $2}
        /^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print "Logical CPUs: " $2}
        /Core\(s\) per socket/ {gsub(/^[ \t]+/, "", $2); print "Cores per socket: " $2}
    '
fi

if command_exists free; then
    free -h | awk '/^Mem:/ {print "Memory total: " $2; print "Memory available: " $7}
    /^Swap:/ {print "Swap total: " $2; print "Swap used: " $3}'
fi

section "STORAGE"
df -hP / | awk 'NR == 2 {
    print "Root filesystem size: " $2
    print "Root filesystem used: " $3
    print "Root filesystem available: " $4
    print "Root filesystem usage: " $5
}'

section "USER AND GROUPS"
printf 'Current user: %s\n' "$(id -un)"
printf 'UID: %s\n' "$(id -u)"
printf 'Groups: %s\n' "$(id -nG)"
if id -nG | tr ' ' '\n' | grep -qx sudo; then
    printf 'Sudo group membership: yes (privileges not independently verified)\n'
else
    printf 'Sudo group membership: no\n'
fi

section "NETWORK CONFIGURATION"
if command_exists ip; then
    printf 'Interfaces: '
    ip -o link show | awk -F': ' '{
        name = $2
        sub(/@.*/, "", name)
        if (NR > 1) printf ", "
        printf "%s", name
    }
    END {print ""}'
    printf 'Default route interface: '
    ip route show default | awk 'NR == 1 {
        for (i = 1; i <= NF; i++) {
            if ($i == "dev") {
                print $(i + 1)
                found = 1
                exit
            }
        }
    }
    END {
        if (!found) print "Not detected"
    }'
else
    printf 'ip command unavailable\n'
fi

if command_exists getent; then
    if getent hosts github.com >/dev/null 2>&1; then
        printf 'DNS lookup for github.com: successful\n'
    else
        printf 'DNS lookup for github.com: failed\n'
    fi
fi

section "DEVOPS TOOLCHAIN"
check_version() {
    local tool="$1"
    local version_flag="${2:---version}"

    if command_exists "$tool"; then
        printf '%-16s installed: ' "$tool"
        "$tool" "$version_flag" 2>&1 | head -n 1
    else
        printf '%-16s not installed\n' "$tool"
    fi
}

check_version git
check_version python3 --version
check_version pip3 --version
check_version bash --version
check_version curl --version
check_version jq --version
check_version node --version
check_version npm --version
check_version docker --version
check_version terraform version
check_version ansible --version
check_version aws --version
check_version kubectl version
check_version helm version
check_version gh --version

section "AUDIT COMPLETE"
printf 'Mode: Read-only\n'
printf 'No system-modifying commands intentionally invoked.\n'
