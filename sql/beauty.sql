-- Схема базы данных «Запись клиентов в салон красоты»

DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS master_services;
DROP TABLE IF EXISTS appointment_statuses;
DROP TABLE IF EXISTS services;
DROP TABLE IF EXISTS masters;
DROP TABLE IF EXISTS clients;

CREATE TABLE clients (
  id        INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(150) NOT NULL,
  phone     VARCHAR(20)  NOT NULL,
  email     VARCHAR(100) NOT NULL
);

CREATE TABLE masters (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  full_name      VARCHAR(150) NOT NULL,
  specialization VARCHAR(100) NOT NULL
);

CREATE TABLE services (
  id               INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(100) NOT NULL UNIQUE,
  price            DECIMAL(8,2) NOT NULL,
  duration_minutes SMALLINT UNSIGNED NOT NULL
);

CREATE TABLE master_services (
  master_id  INT UNSIGNED NOT NULL,
  service_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (master_id, service_id),
  CONSTRAINT fk_ms_master  FOREIGN KEY (master_id)  REFERENCES masters (id),
  CONSTRAINT fk_ms_service FOREIGN KEY (service_id) REFERENCES services (id)
);

CREATE TABLE appointment_statuses (
  id   TINYINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE appointments (
  id                   INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  client_id            INT UNSIGNED NOT NULL,
  master_id            INT UNSIGNED NOT NULL,
  service_id           INT UNSIGNED NOT NULL,
  appointment_datetime DATETIME NOT NULL,
  status_id            TINYINT UNSIGNED NOT NULL DEFAULT 1,
  CONSTRAINT fk_app_client  FOREIGN KEY (client_id)  REFERENCES clients (id),
  CONSTRAINT fk_app_master  FOREIGN KEY (master_id)  REFERENCES masters (id),
  CONSTRAINT fk_app_service FOREIGN KEY (service_id) REFERENCES services (id),
  CONSTRAINT fk_app_status  FOREIGN KEY (status_id)  REFERENCES appointment_statuses (id)
);

INSERT INTO appointment_statuses (name)
VALUES ('Новая'), ('Подтверждена'), ('Выполнена'), ('Отменена');
