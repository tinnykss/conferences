# Конференции.РФ

Портал бронирования помещений для конференций (учебный проект к демоэкзамену 09.02.07).

Команда запуска из корня проекта:

```bash
php -S localhost:8000 -t public
```

## Запуск

1. Создать базу данных и пользователя (в консоли `mysql -u root`):

```sql
CREATE DATABASE IF NOT EXISTS conferences
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'conf'@'localhost' IDENTIFIED BY 'conf_pass_2027';
GRANT ALL PRIVILEGES ON conferences.* TO 'conf'@'localhost';
FLUSH PRIVILEGES;
```

2. Скопировать `config/local.example.php` в `config/local.php` и вписать пароль.
3. Запустить сервер командой выше и открыть http://localhost:8000.
4. Страница должна показать версию PHP, драйвер `mysql` и сообщение «База данных доступна».
