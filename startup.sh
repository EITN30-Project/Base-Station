#!/bin/bash

# Create the TUN interface
sudo ip tuntap add dev tun0 mode tun user eitn30_base

# Assign an IP address
sudo ip addr add 10.0.0.1/24 dev tun0

# Bring the interface up
sudo ip link set tun0 up

# Route traffic back to the mobile unit through the tunnel
sudo ip route add 10.0.0.0/24 dev tun0

# IP Forwarding has been made persistent
# Replace wlan0 with eth0 if you're using Ethernet for Internet
sudo iptables -t nat -A POSTROUTING -o wlan0 -j MASQUERADE

# Allow forwarded traffic through the filter table
sudo iptables -A FORWARD -i tun0 -o wlan0 -j ACCEPT
sudo iptables -A FORWARD -i wlan0 -o tun0 -m state --state RELATED,ESTABLISHED -j ACCEPT
