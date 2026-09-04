# dev_stand — локальные Docker-стенды

Docker Compose project: **`dev-stands`**.

Каталоги по стендам:

| Стенд | Путь | Назначение |
|-------|------|------------|
| Greenplum | `greenplum/` | GP6 / PG9.4 standalone: `DISTRIBUTED BY`, AO/CO, `EXECUTE ON ANY` |
| *(будущие)* | `*/` | Spark, B2C и др. — новые сервисы в `docker-compose.yml` |

## Quick start (одна команда)

Нужен установленный и запущенный **Docker Desktop** (Compose v2: `docker compose`).

```bash
cd dev_stand
bash scripts/bootstrap.sh
```

Скрипт проверит Docker, спросит параметры (Enter = default) и поднимет стенд:

| Переменная | Смысл | Default |
|------------|--------|---------|
| `GP_DATABASE` | БД для хостовых скриптов (`psql`, smoke) | `gp_dq` |
| `GP_USER` | Пользователь | `gpadmin` |
| `GP_PASSWORD` | Пароль (ввод скрыт) | `changeme` |
| `GREENPLUM_DEPLOYMENT` | Режим образа woblerr; закрытый список: `singlenode` / `master` / `segment` | `singlenode` |
| `GREENPLUM_DATABASE_NAME` | БД, которую создаёт образ; default = только что введённый `GP_DATABASE` | `gp_dq` |
| `GP_CONTAINER_NAME` | Имя контейнера активного стенда | `dev_stand_greenplum` |
| `GP_SERVICE_NAME` | Compose service в группе `dev-stands` | `greenplum` |
| `GP_HOST_PORT` | Порт на хосте; у второго стенда bootstrap сам берёт свободный (`15433`…) | `15432` |

Группа Compose **`dev-stands`** уже может существовать — bootstrap подключается к ней и **не удаляет volume**. Занятое имя контейнера:

- **наш** стенд — спросить `r` (переиспользовать) или `n` (новый стенд в той же группе: другое имя, свой volume, порт назначается сам; фрагмент в `stands/<service>.yml`);
- **чужой** контейнер — только новое имя + свой volume.

`--defaults` переиспользует наш стенд и падает, если имя занято чужим объектом. Второй стенд без диалога не создаётся.

Сервис `greenplum` в `docker-compose.yml` запинен (`gpadmin` / `gp_dq` / `singlenode`). Bootstrap поднимает **один** контейнер: `docker compose -p dev-stands -f <один файл> up -d --no-deps`. Чужие контейнеры группы не в команде. Уже существующий контейнер с тем же именем — только `docker start`, без recreate.

Перед записью `.env` — подтверждение `[y/N]`. Затем: один `up` / `start` → `migrate_to_gp_dq.sh` → `smoke.sh`.

Без диалога (CI / повторный старт с уже заданным `.env`):

```bash
bash scripts/bootstrap.sh --defaults
```

`.env` создаётся из `.env.example`; `GREENPLUM_IMAGE` не перезаписывается. `GP_CONTAINER_NAME`, `GP_SERVICE_NAME` и `GP_HOST_PORT` записываются для активного стенда.

IDE (Database Client JDBC): [greenplum/IDE-JDBC.md](greenplum/IDE-JDBC.md)

Проверка стенда:

```bash
docker compose -p dev-stands ps
docker logs dev_stand_greenplum
PGPASSWORD=changeme psql -h localhost -p 15432 -U gpadmin -d gp_dq -c "select version();"
```

Ручной путь (без bootstrap):

```bash
cp .env.example .env
docker compose -p dev-stands -f docker-compose.yml up -d --no-deps greenplum
```

## GP_DATABASE vs GREENPLUM_DATABASE_NAME

Два ключа с одним значением (`gp_dq`) — **два контракта**, не дубль.

- **`GREENPLUM_DATABASE_NAME` / `GREENPLUM_DEPLOYMENT`** — API образа **woblerr/greenplum**. Entrypoint читает их при первом `initdb`. Для **дополнительных** стендов (`stands/*.yml`) их пишет bootstrap. Сервис `greenplum` в `docker-compose.yml` запинен: `gpadmin` / `gp_dq` / `singlenode` / `changeme` — `.env` второго стенда его не переписывает.
- **`GP_DATABASE` / `GP_USER` / `GP_PASSWORD`** — хостовые скрипты проекта (`wait_ready`, `smoke`, `configure_host_access`, `verify_stand`) и env фрагментов. Fallback **ionxwood** не знает `GREENPLUM_*`: в `greenplum/docker-compose.ionxwood.yml` уходит `GP_DB: ${GP_DATABASE}`.

Имя БД оставлено двумя ключами, чтобы не сломать ни образ, ни хостовые скрипты, ни ionxwood. В bootstrap оба спрашиваются; второй по умолчанию копирует первый.

Смена `GREENPLUM_*` после первого старта **не пересоздаёт** кластер (данные в volume). Bootstrap volume не удаляет: либо reuse, либо новый контейнер в группе `dev-stands` со своим volume.

## Управление

| Действие | Команда |
|----------|---------|
| Развернуть / донастроить стенд | `bash scripts/bootstrap.sh` |
| То же без диалога | `bash scripts/bootstrap.sh --defaults` |
| Статус группы | `docker compose -p dev-stands ps` |
| Логи контейнера | `docker logs <имя>` |
| Стоп контейнера | `docker stop <имя>` |

## Контракт подключения для проекта

Для SQL/Python-раннеров в корне репозитория обновите `.env`:

```text
host: localhost
port: 15432
database: gp_dq
username: gpadmin
password: <из dev_stand/.env>
```

Если внешний PostgreSQL 9.4 на `5432` больше не нужен — можно выставить `GP_HOST_PORT=5432` в `dev_stand/.env`.

## Что закрывает / что не закрывает

| Задача | Стенд |
|--------|-------|
| DQ SQL (`dq/`), marts GP DDL | `dev_stand/greenplum` |
| Prime smoke | `dev_stand/greenplum` |
| Cash-flow regression (`*_pg94.py`) | `dev_stand/greenplum` (порт 15432) |
| B2C Spark pipelines | `epkap/depotrusted/devops/b2c-stand/` |
| Remote B2C inventory | `dq_b2c_sql/*/etl/dev_test/runbook.md` |

## Troubleshooting: `TLS handshake timeout` при pull

Если **и** Docker Hub, **и** ghcr.io падают с `TLS handshake timeout` — проблема в сети **Docker daemon**, а не в конкретном образе.

### 1. Диагностика

```bash
bash scripts/check_registry.sh
```

- `curl OK`, `docker pull FAIL` → чинить сеть Docker Desktop (ниже).
- `curl FAIL` для всех HTTPS → VPN/прокси/DNS на уровне системы.

### 2. Что попробовать (Docker Desktop)

1. **Restart** Docker Desktop.
2. **VPN** — включить или выключить (часто одно из двух помогает).
3. **DNS** — Docker Desktop → Settings → Docker Engine, добавить:
   ```json
   {
     "dns": ["8.8.8.8", "1.1.1.1"]
   }
   ```
4. **Proxy** — Settings → Resources → Proxies (если корпоративная сеть).
5. **Registry mirror** (если есть внутреннее зеркало):
   ```json
   {
     "registry-mirrors": ["https://<your-mirror>"]
   }
   ```
   После правки Engine — Apply & Restart.

### 3. Offline image load

Если registry недоступен, загрузите образ с другой машины/канала:

```bash
# на машине с доступом к registry:
docker pull ghcr.io/woblerr/greenplum:6.27.1
docker save ghcr.io/woblerr/greenplum:6.27.1 -o greenplum-6.27.1.tar

# на вашей машине:
docker load -i greenplum-6.27.1.tar
# в .env:
# GREENPLUM_IMAGE=ghcr.io/woblerr/greenplum:6.27.1
bash scripts/bootstrap.sh --defaults
```

### 4. Образы в `.env`

```text
# ghcr (если доступен)
GREENPLUM_IMAGE=ghcr.io/woblerr/greenplum:6.27.1
# Docker Hub
# GREENPLUM_IMAGE=woblerr/greenplum:6.27.1
```

`ionxwood/greenplum:6.21.0` тоже тянется с Docker Hub — при полной блокировке registry не поможет без offline load.

## Fallback-образ

Если `woblerr/greenplum:6.27.1` не стартует на вашей машине, в `.env`:

```text
GREENPLUM_IMAGE=ionxwood/greenplum:6.21.0
GP_USER=postgres
GP_PASSWORD=postgres
GP_DATABASE=test
```

Запуск: укажите образ в `.env` и `bash scripts/bootstrap.sh` (или вручную `docker compose -p dev-stands -f docker-compose.yml -f greenplum/docker-compose.ionxwood.yml up -d --no-deps greenplum`).

## Greenplum object deploy (`deploy.sql`)

Layered restore of [`deploy.sql`](deploy.sql) (1k+ objects):

```bash
# 1) split into topological layers (already run in repo; re-run after deploy.sql changes)
python3 greenplum/deploy/split_deploy.py

# 2) deploy to stand (resilient, logs in greenplum/deploy/logs/)
bash greenplum/scripts/deploy.sh

# 3) single layer only
bash greenplum/scripts/deploy.sh --layer L03_tables
```

Docs: [`greenplum/deploy/DEPLOY_ORDER.md`](greenplum/deploy/DEPLOY_ORDER.md), [`greenplum/deploy/deploy_report.md`](greenplum/deploy/deploy_report.md)

## Документация по стендам

- Greenplum: [greenplum/README.md](greenplum/README.md)
- Registry/network: `bash scripts/check_registry.sh`
