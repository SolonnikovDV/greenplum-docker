# Greenplum dev stand

Standalone Greenplum 6 (PostgreSQL 9.4) для локальной разработки SQL из `dq/` и `marts/`.

## Что поддерживается

- `DISTRIBUTED BY`
- appendoptimized / column-oriented tables
- `EXECUTE ON ANY`
- `gp_segment_id`
- Greenplum planner (`EXPLAIN`)

## Подключение

Параметры из `dev_stand/.env`:

```text
host: 127.0.0.1
port: 15432
database: gp_dq
username: gpadmin
password: <GP_PASSWORD>
```

После старта обязательно (фикс `datistemplate` для IDE):

```bash
bash greenplum/scripts/configure_host_access.sh
bash greenplum/scripts/verify_stand.sh
```

Database Client JDBC: [IDE-JDBC.md](IDE-JDBC.md)

```bash
PGPASSWORD=changeme psql -h localhost -p 15432 -U gpadmin -d postgres -c "select version();"
```

Для Python/psycopg2 — те же параметры в корневом `.env` проекта (`port: 15432`).

## Запуск

Одна команда из корня `dev_stand/` (проверка Docker, диалог `.env`, start + smoke):

```bash
bash scripts/bootstrap.sh
```

Без диалога: `bash scripts/bootstrap.sh --defaults`. Подробности — в [../README.md](../README.md).

Ручной путь:

```bash
cp .env.example .env
docker compose -p dev-stands -f docker-compose.yml up -d --no-deps greenplum
```

## Образ

По умолчанию: `woblerr/greenplum:6.27.1` (PostgreSQL **9.4.26**). Для GP **6.25.3** — сборка: `bash greenplum/scripts/build_gp6253.sh`.

Запасной вариант (если woblerr не стартует):

```bash
# в .env: GREENPLUM_IMAGE=ionxwood/greenplum:6.21.0, GP_USER=postgres, GP_DATABASE=test
bash scripts/bootstrap.sh --defaults
```

См. [docker-compose.ionxwood.yml](docker-compose.ionxwood.yml).

## Ограничения

- Одна нода / мало сегментов — не воспроизводит production spill/workfile-лимиты.
- Корпоративные extension и роли могут отсутствовать.
- Для B2C Spark по-прежнему используйте `epkap/depotrusted/devops/b2c-stand/`.

## Интеграция с тестами проекта

| Сценарий | Entry point |
|----------|-------------|
| DQ smoke loop | `dq/docs/DQ_TESTING_METHODOLOGY.md` |
| Prime deploy | `marts/prime/test_data/deploy_prime_objects_order.md` |
| Cash-flow labs | `marts/err_debug/*_pg94.py` (порт в `.env` → 15432) |
