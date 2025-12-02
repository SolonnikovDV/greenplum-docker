# Примеры работы с Greenplum

## Подключение

```bash
# Использовать скрипт управления
./manage_greenplum.sh psql

# Или напрямую
psql -h localhost -p 5432 -U gpadmin -d postgres

# Через Docker
docker exec -it greenplum-singlenode psql -U gpadmin -d postgres
```

## Основные SQL команды

### Проверка версии

```sql
SELECT version();
```

### Список баз данных

```sql
\l
-- или
SELECT datname FROM pg_database;
```

### Создание базы данных

```sql
CREATE DATABASE my_database;
```

### Переключение на другую БД

```sql
\c my_database
```

### Список таблиц

```sql
\dt
-- или
SELECT tablename FROM pg_tables WHERE schemaname = 'public';
```

### Создание таблицы

```sql
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Вставка данных

```sql
INSERT INTO users (name, email) VALUES 
('John Doe', 'john@example.com'),
('Jane Smith', 'jane@example.com');
```

### Выборка данных

```sql
SELECT * FROM users;
```

### Получение информации о таблице

```sql
\d users
-- или
SELECT * FROM information_schema.columns 
WHERE table_name = 'users';
```

## Резервное копирование и восстановление

### Резервная копия одной БД

```bash
docker exec greenplum-singlenode pg_dump -U gpadmin -d postgres > backup.sql
```

### Резервная копия всех БД

```bash
docker exec greenplum-singlenode pg_dumpall -U gpadmin > full_backup.sql
```

### Восстановление из резервной копии

```bash
docker exec -i greenplum-singlenode psql -U gpadmin -d postgres < backup.sql
```

## Управление пользователями

### Список пользователей

```sql
\du
-- или
SELECT usename FROM pg_user;
```

### Создание нового пользователя

```sql
CREATE USER new_user WITH PASSWORD 'password123';
```

### Предоставление прав

```sql
GRANT ALL PRIVILEGES ON DATABASE my_database TO new_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO new_user;
```

### Изменение пароля

```sql
ALTER USER gpadmin WITH PASSWORD 'new_password';
```

## Управление схемами

### Список схем

```sql
\dn
-- или
SELECT schema_name FROM information_schema.schemata;
```

### Создание схемы

```sql
CREATE SCHEMA my_schema;
```

### Удаление схемы

```sql
DROP SCHEMA my_schema;
```

## Управление расширениями

### Список установленных расширений

```sql
\dx
```

### Установка расширения

```sql
CREATE EXTENSION IF NOT EXISTS uuid-ossp;
```

## Информация о системе

### Размер БД

```sql
SELECT datname, pg_size_pretty(pg_database_size(datname)) 
FROM pg_database 
ORDER BY pg_database_size(datname) DESC;
```

### Размер таблиц

```sql
SELECT schemaname, tablename, pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) 
FROM pg_tables 
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC;
```

### Активные подключения

```sql
SELECT * FROM pg_stat_activity;
```

### Версия и параметры

```sql
SHOW all;
```

## Примеры из контекста вашего проекта

### Загрузка вашего SQL скрипта

```bash
# Например, загрузить dm_aum_client.sql
docker exec -i greenplum-singlenode psql -U gpadmin -d postgres < dm_aum_client.sql
```

### Проверка статистики

```sql
SELECT * FROM dm_aum_client LIMIT 10;
```

## Оптимизация и производительность

### Анализ плана запроса

```sql
EXPLAIN ANALYZE
SELECT * FROM large_table WHERE id > 1000 LIMIT 100;
```

### Создание индекса

```sql
CREATE INDEX idx_user_email ON users(email);
```

### Статистика индексов

```sql
SELECT * FROM pg_stat_user_indexes;
```

## Очистка и обслуживание

### Удаление неиспользуемого места

```sql
VACUUM ANALYZE;
```

### Пересоздание индексов

```sql
REINDEX DATABASE postgres;
```

## Экспорт/Импорт в CSV

### Экспорт в CSV

```sql
COPY users TO STDOUT WITH CSV HEADER;
```

### Импорт из CSV

```sql
COPY users FROM STDIN WITH CSV HEADER;
```

## Полезные системные команды

### Вывести размер памяти

```sql
SELECT pg_size_pretty(pg_database_size('postgres'));
```

### Список всех объектов БД

```sql
\dt+
\di+
\dv+
\df+
```

### Скрипт для сбора метрик

```bash
#!/bin/bash

echo "=== Database Size ==="
docker exec greenplum-singlenode psql -U gpadmin -d postgres -c "SELECT pg_size_pretty(pg_database_size('postgres'));"

echo "=== Active Connections ==="
docker exec greenplum-singlenode psql -U gpadmin -d postgres -c "SELECT count(*) FROM pg_stat_activity;"

echo "=== Version ==="
docker exec greenplum-singlenode psql -U gpadmin -d postgres -c "SELECT version();"
```

---

Для получения более подробной информации используйте встроенную справку PostgreSQL:

```sql
HELP;
\?
```
