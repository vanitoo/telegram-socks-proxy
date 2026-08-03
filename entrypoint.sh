#!/bin/sh
set -eu

if ! id proxy >/dev/null 2>&1; then
    echo "ERROR: user 'proxy' does not exist inside the container" >&2
    exit 1
fi

if [ -z "${PROXY_PASSWD:-}" ]; then
    PROXY_PASSWD="$(
        perl -le 'print map { (a..z,A..Z,0..9)[rand 62] } 0..31'
    )"
fi

echo "proxy:${PROXY_PASSWD}" | chpasswd

MYIP="$(
    dig +short myip.opendns.com @resolver1.opendns.com |
    tail -n1
)"

if [ -z "$MYIP" ]; then
    MYIP="<SERVER_PUBLIC_IP>"
    echo "WARNING: Could not determine the public IP automatically" >&2
fi

echo "=========="
echo "Paste in Telegram and open the link:"
echo
echo "tg://socks?server=${MYIP}&port=1080&user=proxy&pass=${PROXY_PASSWD}"
echo
echo "=========="

exec "$@"
