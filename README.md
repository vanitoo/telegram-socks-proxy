# SOCKS5-прокси для Telegram и браузера

Небольшой Docker-проект для быстрого развёртывания собственного SOCKS5-прокси на базе **Dante**.

Подходит для:

* Telegram (Desktop, Android, iOS);
* браузеров;
* любых приложений с поддержкой SOCKS5.

## Возможности

* SOCKS5 с авторизацией по логину и паролю;
* запуск одной командой через Docker Compose;
* автоматический запуск после перезагрузки сервера (`restart: unless-stopped`);
* создание неограниченного количества пользователей;
* готовая ссылка `tg://...` для подключения Telegram;
* отдельные учётные записи для каждого устройства или пользователя.

---

# Требования

* Linux VPS
* Docker
* Docker Compose

Подойдёт любой VPS с публичным IPv4-адресом.

---

# Быстрый запуск

Клонируйте репозиторий:

```bash
git clone https://github.com/vanituu/telegram-socks-proxy.git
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

Будет выведено примерно следующее:

```
tg://socks?server=1.2.3.4&port=1080&user=proxy&pass=MyVeryStrongPassword
```

Откройте эту ссылку на устройстве с Telegram.

---

# Создание дополнительных пользователей

Для создания новых пользователей используется скрипт:

```bash
./add-user.sh user1
```

Будет автоматически создан пользователь, сгенерирован случайный пароль и выведена ссылка вида:

```
tg://socks?server=1.2.3.4&port=1080&user=user1&pass=xxxxxxxx
```

Можно указать собственный пароль:

```bash
./add-user.sh user2 MyStrongPassword
```

Если пользователь уже существует, пароль будет обновлён.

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

Основная конфигурация Dante находится в:

```
/etc/danted.conf
```

По умолчанию:

* порт — `1080`;
* авторизация — логин/пароль;
* разрешены подключения с любых IP;
* ведётся журнал подключений.

При необходимости параметры можно изменить и пересобрать контейнер.

---

# Безопасность

Рекомендуется:

* использовать длинные случайные пароли;
* не публиковать файл `.env`;
* добавить `.env` в `.gitignore`;
* использовать firewall (UFW или iptables);
* регулярно обновлять контейнер.

---

# Лицензия

MIT.
