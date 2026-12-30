
#!/bin/bash

# CSC 4726 Final Project - Mini Office Server

if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"

# Create department groups if they do not exist
getent group "sales$N" >/dev/null || groupadd "sales$N"
getent group "hr$N" >/dev/null || groupadd "hr$N"

# Create users and assign them to their respective groups
if ! id "ali$N" >/dev/null 2>&1; then
    useradd -m -s /bin/bash -G "sales$N" "ali$N"
else
    usermod -aG "sales$N" "ali$N"
fi

if ! id "sara$N" >/dev/null 2>&1; then
    useradd -m -s /bin/bash -G "sales$N" "sara$N"
else
    usermod -aG "sales$N" "sara$N"
fi

if ! id "omar$N" >/dev/null 2>&1; then
    useradd -m -s /bin/bash -G "hr$N" "omar$N"
else
    usermod -aG "hr$N" "omar$N"
fi

if ! id "zara$N" >/dev/null 2>&1; then
    useradd -m -s /bin/bash -G "hr$N" "zara$N"
else
    usermod -aG "hr$N" "zara$N"
fi

# Create team directories
mkdir -p "/srv/sales$N"
mkdir -p "/srv/hr$N"

# Set ownership and permissions
chown root:"sales$N" "/srv/sales$N"
chmod 2770 "/srv/sales$N"

chown root:"hr$N" "/srv/hr$N"
chmod 2770 "/srv/hr$N"

# Create root-only backup directory
mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "Office server setup completed successfully."
