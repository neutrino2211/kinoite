#!/usr/bin/env bash
# Security Toolbox Setup Script
# Run this AFTER first boot to create a dedicated cysec distrobox
# Usage: ~/.local/bin/setup-security-toolbox

set -euo pipefail

TOOLBOX_NAME="cysec"
IMAGE="registry.fedoraproject.org/fedora-toolbox:43"

echo "🔧 Creating security toolbox: $TOOLBOX_NAME"

# Create the distrobox if it doesn't exist
if ! distrobox list | grep -q "$TOOLBOX_NAME"; then
    distrobox create --name "$TOOLBOX_NAME" --image "$IMAGE"
fi

echo "📦 Installing security tools..."

distrobox enter "$TOOLBOX_NAME" -- sudo dnf install -y \
    nmap \
    nmap-ncat \
    wireshark-cli \
    tcpdump \
    masscan \
    nikto \
    sqlmap \
    hydra \
    john \
    hashcat \
    radare2 \
    rizin \
    gdb \
    strace \
    ltrace \
    binwalk \
    foremost \
    volatility3 \
    yara \
    clamav \
    openssl \
    socat \
    netcat \
    curl \
    wget \
    whois \
    bind-utils \
    p7zip \
    unrar \
    python3-pip \
    golang \
    rust \
    cargo

echo "🐍 Installing Python security tools..."

distrobox enter "$TOOLBOX_NAME" -- pip3 install --user \
    pwntools \
    requests \
    beautifulsoup4 \
    impacket \
    scapy \
    shodan \
    censys \
    httpx \
    dnspython

echo "🔗 Exporting common commands to host..."

# Export frequently used tools to host PATH
for tool in nmap wireshark-cli tcpdump gdb radare2 rizin sqlmap hydra; do
    distrobox enter "$TOOLBOX_NAME" -- distrobox-export --bin "/usr/bin/$tool" 2>/dev/null || true
done

echo ""
echo "✅ Security toolbox ready!"
echo ""
echo "Usage:"
echo "  distrobox enter cysec          # Enter the toolbox"
echo "  nmap, gdb, radare2, etc.       # Exported tools work directly"
echo ""
echo "Note: For tools needing raw sockets (nmap, tcpdump), run inside toolbox with sudo"
