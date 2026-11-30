# Проект базы данных портала «Конференции.РФ»

## 1. Сущности

Основные таблицы (хранят данные, которые вводят люди):

- **users** – пользователи портала, включая администратора.
- **bookings** – заявки на бронирование помещений.
- **reviews** – отзывы о проведённых мероприятиях.

Справочники (короткие фиксированные списки):

- **roles** – роль пользователя: user или admin.
- **rooms** – помещения: Аудитория, Коворкинг, Кинозал.
- **payment_methods** – способы оплаты: при очном посещении, переводом по СБП.
- **statuses** – статусы заявки: Новая, Мероприятие назначено, Завершено.

Не вынесены в таблицы: «портал» (название системы), «мероприятие» (описывается заявкой), «дата начала» (поле заявки).

## 2. Таблицы, поля и ограничения

### roles
| Поле | Тип | Ограничения |
|---|---|---|
| id | TINYINT UNSIGNED | первичный ключ, автоинкремент |
| name | VARCHAR(20) | обязательное, уникальное |

### users
| Поле | Тип | Ограничения |
|---|---|---|
| id | INT UNSIGNED | первичный ключ, автоинкремент |
| login | VARCHAR(50) | обязательное, уникальное |
| password_hash | VARCHAR(255) | обязательное (под хеш пароля) |
| full_name | VARCHAR(150) | обязательное |
| phone | VARCHAR(20) | обязательное (строка, а не число) |
| email | VARCHAR(100) | обязательное |
| role_id | TINYINT UNSIGNED | внешний ключ на roles.id, по умолчанию 1 |
| created_at | DATETIME | по умолчанию текущее время |

### rooms
| Поле | Тип | Ограничения |
|---|---|---|
| id | TINYINT UNSIGNED | первичный ключ, автоинкремент |
| name | VARCHAR(100) | обязательное, уникальное |

### payment_methods
| Поле | Тип | Ограничения |
|---|---|---|
| id | TINYINT UNSIGNED | первичный ключ, автоинкремент |
| name | VARCHAR(50) | обязательное, уникальное |

### statuses
| Поле | Тип | Ограничения |
|---|---|---|
| id | TINYINT UNSIGNED | первичный ключ, автоинкремент |
| name | VARCHAR(50) | обязательное, уникальное |

### bookings
| Поле | Тип | Ограничения |
|---|---|---|
| id | INT UNSIGNED | первичный ключ, автоинкремент |
| user_id | INT UNSIGNED | внешний ключ на users.id, обязательное |
| room_id | TINYINT UNSIGNED | внешний ключ на rooms.id, обязательное |
| start_date | DATE | обязательное (дата начала) |
| payment_method_id | TINYINT UNSIGNED | внешний ключ на payment_methods.id, обязательное |
| status_id | TINYINT UNSIGNED | внешний ключ на statuses.id, по умолчанию 1 («Новая») |
| created_at | DATETIME | по умолчанию текущее время |

### reviews
| Поле | Тип | Ограничения |
|---|---|---|
| id | INT UNSIGNED | первичный ключ, автоинкремент |
| booking_id | INT UNSIGNED | внешний ключ на bookings.id, уникальное, обязательное |
| text | TEXT | обязательное |
| created_at | DATETIME | по умолчанию текущее время |

Выбор типов: телефон хранится строкой, потому что содержит скобки и дефисы; дата начала имеет тип DATE, чтобы работали сортировка и сравнение; для пароля поле на 255 символов, так как в базе лежит хеш, а не сам пароль.

## 3. Связи

- Одна роль – много пользователей (users.role_id → roles.id).
- Один пользователь – много заявок (bookings.user_id → users.id).
- Одно помещение – много заявок (bookings.room_id → rooms.id).
- Один способ оплаты – много заявок (bookings.payment_method_id → payment_methods.id).
- Один статус – много заявок (bookings.status_id → statuses.id).
- Одна заявка – не более одного отзыва (reviews.booking_id → bookings.id, уникальное).

Дублирования нет: ФИО лежит только в users, название помещения только в rooms, название статуса только в statuses. Заявка хранит только номера.

## 4. Схема связей

```text
roles          payment_methods     rooms          statuses
 id PK          id PK               id PK          id PK
 name           name                name           name
  |              |                   |              |
  | 1:N          | 1:N               | 1:N          | 1:N
users            |                   |              |
 id PK           +-------+   +-------+   +----------+
 login                   |   |           |
 password_hash           bookings -------+
 full_name               id PK
 phone                   user_id FK -> users.id
 email                   room_id FK -> rooms.id
 role_id FK              payment_method_id FK
  |                      status_id FK
  | 1:N (user_id)        start_date, created_at
  +--------------------->   |
                            | 1:1
                          reviews
                           id PK
                           booking_id FK (уникальное)
                           text, created_at
```

## 5. Дополнительное задание: запись клиентов в салон красоты

Шаг 1. Существительные: клиент, мастер, услуга, запись, дата и время, статус, цена, салон, отзыв.

Шаг 2. Хранимые сущности: клиент, мастер, услуга, запись, статус. Салон не нужен (он один), цена и дата – поля.

Шаг 3. Таблицы:

- **clients** (id, full_name, phone, email) – клиенты.
- **masters** (id, full_name, specialization) – мастера.
- **services** (id, name, price, duration_minutes) – услуги.
- **master_services** (master_id, service_id) – какие услуги выполняет какой мастер.
- **appointment_statuses** (id, name) – справочник: Новая, Подтверждена, Выполнена, Отменена.
- **appointments** (id, client_id, master_id, service_id, appointment_datetime, status_id) – записи клиентов.

Шаг 4. Справочник: appointment_statuses.

Шаг 5. Связи:

- Один клиент – много записей (appointments.client_id).
- Один мастер – много записей (appointments.master_id).
- Одна услуга – много записей (appointments.service_id).
- Один статус – много записей (appointments.status_id).
- Мастер – много услуг и услуга – много мастеров, поэтому связь через таблицу master_services (составной ключ master_id + service_id).
