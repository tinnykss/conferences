# Проверочные запросы

## 1. Справочники заполнены

```sql
SELECT id, name FROM statuses; SELECT id, name FROM rooms; SELECT id, name FROM payment_methods; SELECT id, name FROM roles;
```

Результат:

```text
+----+-------------------------------------------+
| id | name                                      |
+----+-------------------------------------------+
|  3 | Завершено                                 |
|  2 | Мероприятие назначено                     |
|  1 | Новая                                     |
+----+-------------------------------------------+
+----+--------------------+
| id | name               |
+----+--------------------+
|  1 | Аудитория          |
|  3 | Кинозал            |
|  2 | Коворкинг          |
+----+--------------------+
+----+--------------------------------------+
| id | name                                 |
+----+--------------------------------------+
|  2 | Переводом по СБП                     |
|  1 | При очном посещении                  |
+----+--------------------------------------+
+----+-------+
| id | name  |
+----+-------+
|  2 | admin |
|  1 | user  |
+----+-------+
```

## 2. Администратор есть и имеет роль admin

```sql
SELECT u.login, r.name AS role FROM users u JOIN roles r ON r.id = u.role_id;
```

Результат:

```text
+----------+-------+
| login    | role  |
+----------+-------+
| Conf2027 | admin |
+----------+-------+
```

## 2а. Пароль хранится в виде хеша

```sql
SELECT login, password_hash FROM users;
```

Результат:

```text
+----------+--------------------------------------------------------------+
| login    | password_hash                                                |
+----------+--------------------------------------------------------------+
| Conf2027 | $2y$12$CsAnTICbmz6njhyvduf0eesSqGDyMKuvnfon2qPqjBE515RspgABa |
+----------+--------------------------------------------------------------+
```

## 3. Внешний ключ защищает от несуществующего пользователя (ожидается ошибка)

```sql
INSERT INTO bookings (user_id, room_id, start_date, payment_method_id) VALUES (9999, 1, '2027-03-01', 1);
```

Результат:

```text
ERROR 1452 (23000) at line 1: Cannot add or update a child row: a foreign key constraint fails (`conferences`.`bookings`, CONSTRAINT `fk_bookings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`))
```

## 4. Заявка получает статус по умолчанию

```sql
INSERT INTO bookings (user_id, room_id, start_date, payment_method_id) VALUES (1, 1, '2027-03-01', 1); SELECT b.id, s.name AS status FROM bookings b JOIN statuses s ON s.id = b.status_id;
```

Результат:

```text
+----+------------+
| id | status     |
+----+------------+
|  1 | Новая      |
+----+------------+
```

## 5. Список заявок с названиями вместо номеров

```sql
SELECT b.id, u.login, rm.name AS room, b.start_date, pm.name AS payment, s.name AS status FROM bookings b JOIN users u ON u.id = b.user_id JOIN rooms rm ON rm.id = b.room_id JOIN payment_methods pm ON pm.id = b.payment_method_id JOIN statuses s ON s.id = b.status_id ORDER BY b.created_at DESC;
```

Результат:

```text
+----+----------+--------------------+------------+--------------------------------------+------------+
| id | login    | room               | start_date | payment                              | status     |
+----+----------+--------------------+------------+--------------------------------------+------------+
|  1 | Conf2027 | Аудитория          | 2027-03-01 | При очном посещении                  | Новая      |
+----+----------+--------------------+------------+--------------------------------------+------------+
```

