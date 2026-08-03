docker compose pull

docker compose down -v
docker compose build --no-cache
docker compose up -d

echo
echo "Telegram proxy link:"
docker compose logs --no-color danted | grep 'tg://' | tail -n1
