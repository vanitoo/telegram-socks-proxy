Вот обновлённый README с добавленной установкой Docker (в разделе **Требования** + отдельный блок установки):

---

# SOCKS5-прокси для Telegram и браузера

Небольшой Docker-проект для быстрого развёртывания собственного SOCKS5-прокси на базе **Dante**.

Подходит для:

* Telegram (Desktop, Android, iOS);
* браузеров;
* любых приложений с поддержкой SOCKS5.

---

## Возможности

* SOCKS5 с авторизацией по логину и паролю;
* запуск одной командой через Docker Compose;
* автоматический запуск после перезагрузки сервера (`restart: unless-stopped`);
* создание неограниченного количества пользователей;
* готовая ссылка `tg://...` для подключения Telegram;
* отдельные учётные записи для каждого устройства или пользователя.

---

# Требования

* Linux VPS (Ubuntu / Debian)
* Docker
* Docker Compose
* Публичный IPv4-адрес

---

# Установка Docker

Если Docker не установлен:

```bash
apt update

sudo apt install docker.io
sudo apt install docker-compose

sudo groupadd docker
sudo usermod -aG docker $USER
```

После этого **перезайдите в SSH-сессию**, чтобы применились права группы `docker`.

Проверка:

```bash
docker --version
docker compose version
```

---

# Быстрый запуск

Клонируйте репозиторий:

```bash
git clone https://github.com/vanitoo/telegram-socks-proxy.git
cd telegram-socks-proxy
```

Создайте файл `.env`:

```dotenv
PROXY_PASSWD=MyVeryStrongPassword
```

Запустите сервис:

```bash
docker compose up -d --build
```

Проверьте, что контейнер запустился:

```bash
docker compose ps
```

---

# Первый пользователь

По умолчанию используется пользователь:

```
login: proxy
password: значение PROXY_PASSWD
```

Получить ссылку для Telegram:

```bash
docker compose logs
```

или

```bash
docker logs <container>
```

Будет выведено:

```
tg://socks?server=1.2.3.4&port=1080&user=proxy&pass=MyVeryStrongPassword
```

---

# Создание дополнительных пользователей

```bash
./add-user.sh user1
```

или с паролем:

```bash
./add-user.sh user2 MyStrongPassword
```

---

# Обновление

```bash
./docker_compose_restart.sh
```

или

```bash
docker compose pull
docker compose down -v
docker compose up -d
```

---

# Остановка

```bash
./docker_compose_down.sh
```

или

```bash
docker compose down
```

---

# Конфигурация

Основная конфигурация Dante:

```
/etc/danted.conf
```

---

# Безопасность

* используйте длинные пароли;
* не публикуйте `.env`;
* добавьте `.env` в `.gitignore`;
* используйте firewall;
* регулярно обновляйте контейнер.

---

# Лицензия

MIT

---

Если хочешь, я могу дальше улучшить README до уровня “GitHub trending” (добавить badges, one-line install, systemd автозапуск, схемы архитектуры и т.д.).
