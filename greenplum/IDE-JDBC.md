# Database Client JDBC — Greenplum dev_stand

Подключение к coordinator (PostgreSQL 9.4.26 внутри Greenplum 6).

## Параметры

| Поле | Значение |
|------|----------|
| Dialect | **Common** (для GP6; PostgreSQL тоже работает после `configure_catalog.sh`) |
| Driver JAR | `dev_stand/greenplum/postgresql-42.7.13.jar` |
| Driver class | `org.postgresql.Driver` |
| JDBC URL | `jdbc:postgresql://127.0.0.1:15432/gp_dq` |
| Username | `gpadmin` |
| Password | `changeme` (из `dev_stand/.env`) |
| SSL | disable / `sslmode=disable` |

**Не** вставляйте логин/пароль в URL как `jdbc:postgresql://user:pass@host/...` — только отдельные поля User/Password.

## После старта стенда

```bash
cd dev_stand
bash greenplum/scripts/configure_host_access.sh
bash greenplum/scripts/migrate_to_gp_dq.sh    # клон postgres → gp_dq (IDE-visible)
bash greenplum/scripts/verify_stand.sh
```

## Версия

Ожидаемая связка: **Greenplum 6.x + PostgreSQL 9.4.26**.

По умолчанию образ `ghcr.io/woblerr/greenplum:6.27.1` (PG 9.4.26). Для **6.25.3** (тот же PG 9.4.26):

```bash
bash greenplum/scripts/build_gp6253.sh 6.25.3
```

**Требует** `ubuntu:22.04` с Docker Hub. При `connection reset by peer` — сеть Docker, не скрипт.
Используйте 6.27.1 или почините registry (`bash scripts/check_registry.sh`, README Troubleshooting).

```bash
# GREENPLUM_IMAGE=gp-dq-greenplum:6.25.3 в .env
bash scripts/bootstrap.sh --defaults
```

## Troubleshooting

| Симптом | Причина | Решение |
|---------|---------|---------|
| Только раздел Security | `postgres.datistemplate = true` | `bash greenplum/scripts/migrate_to_gp_dq.sh` + JDBC к `gp_dq` |
| ClassNotFoundException driverClass | неверный driver class | `org.postgresql.Driver` |
| Пустое дерево на PostgreSQL dialect | PG 9.4 catalog | Dialect **Common** |
