#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /



# Packages

dnf -y install \
    bootc \
    cockpit-{files,networkmanager,podman,selinux,system,storaged,machines,sosreport} \
    firewalld \
    open-vm-tools \
    podman \
    podman-compose \
    pv \
    qemu-guest-agent \
    nano \
    tmux \
    wireguard-tools \
    distrobox \
    man-db \
    rclone \
    samba \
    samba-usershares \
    xdg-dbus-proxy \
    xdg-user-dirs


dnf -y install --setopt=install_weak_deps=False \
    tuned \
    tuned-profiles-atomic

# Post install

sed -i 's/#AutomaticUpdatePolicy.*/AutomaticUpdatePolicy=stage/' /etc/rpm-ostreed.conf
cp -a /etc/firewalld/firewalld-server.conf /etc/firewalld/firewalld.conf

systemctl enable podman.service
systemctl enable podman-restart.service
