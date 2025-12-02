# Greenplum Single Node Docker Deployment

## Описание

Этот набор скриптов позволяет быстро развернуть Greenplum Database в режиме single node на локальной машине в Docker контейнере.

### Характеристики

- **Greenplum Version**: Based on PostgreSQL 9.4.26
- **Режим развертывания**: Single Node (Singlenode)
- **Платформа**: Docker (локальное развертывание)
- **OS**: Ubuntu
- **Порт по умолчанию**: 5432

## Файлы проекта

```
.
├── docker-compose.yml              # Docker Compose конфигурация
├── deploy_greenplum.sh             # Основной скрипт развертывания
├── manage_greenplum.sh             # Скрипт управления контейнером
├── gpinitsystem_singlenode         # Конфиг инициализации Greenplum
├── .env.greenplum                  # Учетные данные для подключения
├── init-scripts/
│   └── init-db.sh                  # Скрипт инициализации БД
└── README.md                        # Этот файл
```

## Предварительные требования

- Docker установлен и запущен
- Docker Compose установлен (версия 3.8+)
- 4+ ГБ свободной памяти
- 10+ ГБ свободного места на диске

## Быстрый старт

### 1. Развертывание

```bash
# Сделать скрипты исполняемыми
chmod +x deploy_greenplum.sh manage_greenplum.sh

# Запустить развертывание
./deploy_greenplum.sh
```

Скрипт автоматически:
- Проверит предварительные условия (Docker, Docker Compose)
- Загрузит образ Greenplum
- Создаст и запустит контейнер
- Дождется инициализации БД
- Проверит подключение
- Выведет учетные данные для подключения

### 2. Подключение к БД

После успешного развертывания вы сможете подключиться несколькими способами:

#### Способ 1: Через утилиту управления

```bash
./manage_greenplum.sh psql
```

#### Способ 2: Прямое подключение с psql

```bash
psql -h localhost -p 5432 -U gpadmin -d postgres
```

Пароль: `gpadmin`

#### Способ 3: Через Docker контейнер

```bash
docker exec -it greenplum-singlenode psql -U gpadmin -d postgres
```

## Команды управления

### Основные операции

```bash
# Запустить контейнер
./manage_greenplum.sh start

# Остановить контейнер
./manage_greenplum.sh stop

# Перезагрузить контейнер
./manage_greenplum.sh restart

# Показать статус
./manage_greenplum.sh status

# Показать логи
./manage_greenplum.sh logs

# Проверить здоровье БД
./manage_greenplum.sh health

# Показать версию Greenplum
./manage_greenplum.sh version
```

### Управление данными

```bash
# Удалить контейнер и все данные (⚠️ осторожно!)
./manage_greenplum.sh clean

# Показать учетные данные для подключения
./manage_greenplum.sh info
```

## Учетные данные для подключения

Все учетные данные сохранены в файле `.env.greenplum`:

```
HOST=localhost
PORT=5432
DATABASE=postgres
MASTER_USER=gpadmin
MASTER_PASSWORD=gpadmin
```

## Примеры использования

### Создание базы данных

```bash
docker exec -it greenplum-singlenode psql -U gpadmin -d postgres -c "CREATE DATABASE my_database;"
```

### Выполнение SQL скрипта

```bash
docker exec -it greenplum-singlenode psql -U gpadmin -d postgres -f /path/to/script.sql
```

### Экспорт/Импорт данных

```bash
# Экспорт
docker exec greenplum-singlenode pg_dump -U gpadmin -d postgres > backup.sql

# Импорт
docker exec -i greenplum-singlenode psql -U gpadmin -d postgres < backup.sql
```

## Решение проблем

### Контейнер не запускается

```bash
# Проверить логи
./manage_greenplum.sh logs

# Или через Docker
docker-compose logs -f
```

### Проблемы с портом 5432

Если порт 5432 уже занят:

1. Найдите и остановите другой процесс
2. Или измените порт в `docker-compose.yml`:

```yaml
ports:
  - "5433:5432"  # Используйте другой порт хоста
```

### Проблемы с памятью

Greenplum требует достаточно памяти. Увеличьте лимит памяти в Docker:

- Docker Desktop → Preferences → Resources → Memory

### БД недоступна после перезагрузки

```bash
./manage_greenplum.sh start
```

## Очистка и удаление

### Остановить без удаления данных

```bash
./manage_greenplum.sh stop
```

### Полная очистка (удаляет данные)

```bash
./manage_greenplum.sh clean
```

Или через docker-compose:

```bash
docker-compose down -v
```

## Мониторинг и логирование

### Просмотр логов развертывания

```bash
cat greenplum_deployment.log
```

### Логи контейнера

```bash
docker-compose logs --tail=100 -f
```

### Проверка статуса БД

```bash
./manage_greenplum.sh health
```

## Специальные возможности

### Постоянное хранилище

Данные хранятся в Docker volume и сохраняются между перезагрузками контейнера.

### Системные параметры

В `docker-compose.yml` установлены параметры ядра для оптимальной работы:
- `kernel.shmmax=1073741824`
- `kernel.shmmni=4096`

### Проверка здоровья

Контейнер автоматически проверяется на здоровье каждые 10 секунд.

## Поддерживаемые версии

- Greenplum 5.29.0 (основана на PostgreSQL 9.4.26)
- Ubuntu как базовая ОС

## Дополнительные ресурсы

- [Документация Greenplum](https://docs.vmware.com/en/VMware-Greenplum/)
- [Docker Hub - Greenplum](https://hub.docker.com/r/pivotaldata/greenplum-db-ubuntu)
- [PostgreSQL 9.4 Documentation](https://www.postgresql.org/docs/9.4/index.html)

## Лицензирование

Используется официальный образ Greenplum от Pivotal Data.

## Дата создания

27 ноября 2025

## Контрольный список развертывания

- [ ] Docker установлен и работает
- [ ] Docker Compose установлен
- [ ] Сделаны скрипты исполняемыми (`chmod +x *.sh`)
- [ ] Запущен `./deploy_greenplum.sh`
- [ ] Проверено подключение через `./manage_greenplum.sh health`
- [ ] Скопированы учетные данные из `.env.greenplum`
- [ ] Протестирована связь с БД

---

**Автор**: Автоматический скрипт развертывания  
**Версия**: 1.0  
**Дата обновления**: 27 ноября 2025
