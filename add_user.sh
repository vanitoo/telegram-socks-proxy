#!/bin/sh
set -eu

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
    echo "Usage:"
    echo "  $0 <username> [password]"
    echo
    echo "Examples:"
    echo "  $0 user1"
    echo "  $0 user2 MyStrongPassword"
    exit 1
fi

USERNAME="$1"

if [ $# -eq 2 ]; then
    PASSWORD="$2"
else
    PASSWORD="$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c32)"
fi

if ! id "$USERNAME" >/dev/null 2>&1; then
    useradd \
        --create-home \
        --shell /usr/sbin/nologin \
        "$USERNAME"
fi

echo "${USERNAME}:${PASSWORD}" | chpasswd

MYIP="$(dig +short myip.opendns.com @resolver1.opendns.com | tail -n1)"

echo
echo "========================================"
echo "User:     ${USERNAME}"
echo "Password: ${PASSWORD}"
echo
echo "Telegram:"
echo "tg://socks?server=${MYIP}&port=1080&user=${USERNAME}&pass=${PASSWORD}"
echo "========================================"
