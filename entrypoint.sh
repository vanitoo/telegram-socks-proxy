#!/bin/sh
set -e

MYIP="$(dig +short myip.opendns.com @resolver1.opendns.com | tail -n1)"

if [ -z "$PROXY_PASSWD" ]; then
  PROXY_PASSWD="$(perl -le 'print map { (a..z,A..Z,0..9)[rand 62] } 0..pop' 16)"
fi

echo "proxy:${PROXY_PASSWD}" | chpasswd

echo "=========="
echo "Paste in Telegram and click link below:"
echo ""
echo "tg://socks?server=${MYIP}&port=1080&user=proxy&pass=${PROXY_PASSWD}"
echo ""
echo "=========="

exec "$@"
