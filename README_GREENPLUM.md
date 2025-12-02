# 🚀 Greenplum Single Node Docker - Полный набор скриптов

## 📌 Содержание

Этот проект содержит полный набор скриптов и конфигураций для развертывания Greenplum Database (PostgreSQL 9.4.26) в Docker контейнере на локальной машине в режиме single node.

---

## 📂 Структура файлов

### 🔴 **КРИТИЧЕСКИЕ ФАЙЛЫ** (для развертывания)

| Файл | Описание | Действие |
|------|---------|---------|
| `docker-compose.yml` | Конфиг Docker Compose | ⚙️ Конфигурация сервиса |
| `deploy_greenplum.sh` | Главный скрипт развертывания | 🚀 **ЗАПУСТИТЬ ПЕРВЫМ** |
| `.env.greenplum` | Учетные данные для подключения | 🔐 Сохраняет кредиты |

### 🟠 **ВСПОМОГАТЕЛЬНЫЕ СКРИПТЫ**

| Файл | Описание | Использование |
|------|---------|---------------|
| `manage_greenplum.sh` | Управление контейнером | `./manage_greenplum.sh help` |
| `QUICKSTART.sh` | Быстрый старт | `./QUICKSTART.sh` |
| `MACOS_SETUP.sh` | Инструкции для macOS | `cat MACOS_SETUP.sh` |

### 🟡 **КОНФИГУРАЦИОННЫЕ ФАЙЛЫ**

| Файл | Описание | Назначение |
|------|---------|-----------|
| `gpinitsystem_singlenode` | Конфиг инициализации | Параметры Greenplum |
| `Dockerfile` | Dockerfile (опционально) | Кастомный образ |
| `init-scripts/init-db.sh` | Скрипт инициализации | Инициализация БД |

### 🟢 **ДОКУМЕНТАЦИЯ**

| Файл | Описание | Для кого |
|------|---------|---------|
| `README.md` | Этот файл | Общий обзор |
| `GREENPLUM_README.md` | Полное руководство (7.7 KB) | Полная информация |
| `GREENPLUM_EXAMPLES.md` | Примеры SQL команд (5.5 KB) | SQL примеры |
| `DEPLOYMENT_SUMMARY.md` | Сводка развертывания | Краткая сводка |

---

## 🚀 БЫСТРЫЙ СТАРТ (3 шага)

### ✅ Шаг 1: Проверить Docker

```bash
docker --version
docker-compose --version
```

### ✅ Шаг 2: Развернуть

```bash
./deploy_greenplum.sh
```

Ожидайте 5-10 минут. Скрипт автоматически:
- Загрузит образ Greenplum
- Создаст контейнер
- Инициализирует БД
- Проверит подключение
- Выведет кредиты

### ✅ Шаг 3: Подключиться

```bash
./manage_greenplum.sh psql
```

**Готово!** 🎉

---

## 💾 УЧЕТНЫЕ ДАННЫЕ ДЛЯ ПОДКЛЮЧЕНИЯ

Все кредиты сохранены в файле `.env.greenplum`:

```
HOST=localhost
PORT=5432
DATABASE=postgres
MASTER_USER=gpadmin
MASTER_PASSWORD=gpadmin
CONNECTION_STRING=postgresql://gpadmin:gpadmin@localhost:5432/postgres
```

---

## 🎮 КОМАНДЫ УПРАВЛЕНИЯ

### Просмотр справки
```bash
./manage_greenplum.sh help
```

### Управление сервисом
```bash
./manage_greenplum.sh start        # Запустить
./manage_greenplum.sh stop         # Остановить
./manage_greenplum.sh restart      # Перезагрузить
./manage_greenplum.sh status       # Статус
```

### Информация и диагностика
```bash
./manage_greenplum.sh health       # Проверить здоровье
./manage_greenplum.sh version      # Версия Greenplum
./manage_greenplum.sh info         # Кредиты подключения
./manage_greenplum.sh logs         # Логи контейнера
```

### БД и данные
```bash
./manage_greenplum.sh psql         # Подключиться к БД
./manage_greenplum.sh clean        # Удалить контейнер и данные ⚠️
```

---

## 🔌 СПОСОБЫ ПОДКЛЮЧЕНИЯ К БД

### Способ 1️⃣ - Через утилиту управления (рекомендуется)
```bash
./manage_greenplum.sh psql
```

### Способ 2️⃣ - Прямой psql
```bash
psql -h localhost -p 5432 -U gpadmin -d postgres
# Password: gpadmin
```

### Способ 3️⃣ - Через Docker
```bash
docker exec -it greenplum-singlenode psql -U gpadmin -d postgres
```

### Способ 4️⃣ - Строка подключения
```
postgresql://gpadmin:gpadmin@localhost:5432/postgres
```

### Способ 5️⃣ - Через Docker Compose
```bash
docker-compose exec greenplum psql -U gpadmin -d postgres
```

---

## 💻 ПРИМЕРЫ КОМАНД

### SQL операции в БД

```bash
# Создать базу
docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "CREATE DATABASE my_db;"

# Выполнить SQL файл
docker exec -i greenplum-singlenode psql -U gpadmin -d postgres \
  < my_script.sql

# Выборка данных
docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "SELECT * FROM my_table LIMIT 10;"
```

### Резервное копирование

```bash
# Backup всей БД
docker exec greenplum-singlenode pg_dump -U gpadmin -d postgres \
  > backup_$(date +%Y%m%d).sql

# Restore
docker exec -i greenplum-singlenode psql -U gpadmin -d postgres \
  < backup_20251127.sql
```

### Информация о системе

```bash
# Версия
./manage_greenplum.sh version

# Размер БД
docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "SELECT pg_size_pretty(pg_database_size('postgres'));"

# Статистика подключений
docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "SELECT count(*) FROM pg_stat_activity;"
```

---

## 📋 ПОЛНАЯ ДОКУМЕНТАЦИЯ

### 📖 GREENPLUM_README.md

Полное руководство (7.7 KB) с информацией о:
- ✅ Развертывании
- ✅ Управлении контейнером
- ✅ Решении проблем
- ✅ Мониторинге и логировании
- ✅ Специальных возможностях

Просмотр:
```bash
cat GREENPLUM_README.md
# или
less GREENPLUM_README.md
```

### 💻 GREENPLUM_EXAMPLES.md

Примеры SQL команд (5.5 KB) с примерами:
- ✅ Подключения
- ✅ Базовых SQL операций
- ✅ Резервного копирования
- ✅ Управления пользователями
- ✅ Оптимизации производительности

Просмотр:
```bash
cat GREENPLUM_EXAMPLES.md
```

### 🍎 MACOS_SETUP.sh

Специфические инструкции для macOS:
- ✅ Установка Docker Desktop
- ✅ Настройка памяти и ресурсов
- ✅ Решение проблем на macOS
- ✅ Intel vs Apple Silicon

Просмотр:
```bash
./MACOS_SETUP.sh
# или
cat MACOS_SETUP.sh
```

---

## ⚙️ ХАРАКТЕРИСТИКИ РАЗВЕРТЫВАНИЯ

| Параметр | Значение |
|----------|----------|
| **Greenplum Version** | 5.29.0 |
| **PostgreSQL Version** | 9.4.26 |
| **Режим** | Single Node |
| **Платформа** | Docker |
| **ОС** | Ubuntu |
| **Порт** | 5432 |
| **Пользователь** | gpadmin |
| **Пароль** | gpadmin |
| **Хранилище** | Docker Volume |

---

## 🔧 ТЕХНИЧЕСКИЕ ДЕТАЛИ

### Docker Compose сервис

```yaml
Service Name: greenplum
Container: greenplum-singlenode
Image: pivotaldata/greenplum-db-ubuntu:5.29.0
Port: 5432:5432
Volume: greenplum_data (для данных)
Health Check: pg_isready каждые 10 секунд
```

### Переменные окружения

```bash
PGDATA=/gpdata/master/gpsne-1
MASTER_DATA_DIRECTORY=/gpdata/master/gpsne-1
GPADMIN_PASSWORD=gpadmin
POSTGRES_PASSWORD=gpadmin
LOCALE=C
```

### Системные параметры

```bash
kernel.shmmax=1073741824
kernel.shmmni=4096
```

---

## 💡 ПОЛЕЗНЫЕ СОВЕТЫ

1. **Сохраняет данные** - Данные между перезагрузками сохраняются в томе
2. **Простое управление** - Используйте `manage_greenplum.sh` для всех операций
3. **Логирование** - Все логи развертывания в `greenplum_deployment.log`
4. **Резервные копии** - Не забывайте делать резервные копии!
5. **Производственность** - Для production измените пароль!

---

## ⚠️ ПРЕДВАРИТЕЛЬНЫЕ ТРЕБОВАНИЯ

- ✅ Docker установлен и запущен
- ✅ Docker Compose v3.8+
- ✅ Минимум 4GB RAM (рекомендуется 8GB)
- ✅ Минимум 10GB свободного места
- ✅ macOS, Linux или Windows (WSL2)

---

## 🆘 РЕШЕНИЕ ПРОБЛЕМ

### Проблема: "Docker not found"
```bash
# Установите Docker Desktop
# https://www.docker.com/products/docker-desktop
```

### Проблема: "Port 5432 in use"
```bash
# Найдите процесс на порту
lsof -i :5432
# Измените порт в docker-compose.yml
```

### Проблема: "Out of memory"
```bash
# Увеличьте память Docker Desktop
# Preferences → Resources → Memory: 8GB
```

### Проблема: "Container won't start"
```bash
./manage_greenplum.sh logs  # Проверить логи
./manage_greenplum.sh clean # Удалить контейнер
./deploy_greenplum.sh       # Начать заново
```

---

## 📞 ПОЛУЧИТЬ ПОМОЩЬ

```bash
# Справка по командам
./manage_greenplum.sh help

# Просмотр логов развертывания
cat greenplum_deployment.log

# Просмотр логов контейнера
docker-compose logs -f

# Статус контейнера
./manage_greenplum.sh status

# Полная документация
cat GREENPLUM_README.md
```

---

## 🎯 ТИПИЧНЫЙ WORKFLOW

### 👤 Пользователь (Разработчик)

```bash
# День 1 - Развертывание
./deploy_greenplum.sh
cat .env.greenplum                    # Скопировать кредиты

# День 2-N - Использование
./manage_greenplum.sh psql            # Подключиться
# работа с БД...
exit                                  # Выход
./manage_greenplum.sh stop            # Остановить

# При необходимости
./manage_greenplum.sh start           # Запустить
./manage_greenplum.sh health          # Проверить здоровье
```

### 🔨 DevOps инженер

```bash
# Развертывание
./deploy_greenplum.sh

# Резервное копирование
docker exec greenplum-singlenode pg_dump -U gpadmin -d postgres > backup.sql

# Мониторинг
./manage_greenplum.sh health
./manage_greenplum.sh status

# Обслуживание
docker-compose logs
docker stats greenplum-singlenode
```

---

## 📊 СТРУКТУРА ДАННЫХ В КОНТЕЙНЕРЕ

```
/gpdata/
├── master/
│   └── gpsne-1/              # Master данные
└── primary/                  # Primary данные
```

---

## 🎁 ДОПОЛНИТЕЛЬНЫЕ ВОЗМОЖНОСТИ

### Экспорт в CSV

```bash
docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "COPY table_name TO STDOUT WITH CSV HEADER;" > export.csv
```

### Импорт из CSV

```bash
docker exec -i greenplum-singlenode psql -U gpadmin -d postgres \
  -c "COPY table_name FROM STDIN WITH CSV HEADER;" < import.csv
```

### Создание пользователя

```bash
docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "CREATE USER newuser WITH PASSWORD 'password';"
```

---

## 📝 КОНТРОЛЬНЫЙ СПИСОК

- [ ] Docker установлен и работает
- [ ] Docker Compose установлен
- [ ] Память Docker установлена на 4GB+
- [ ] Скрипты исполняемы (`chmod +x *.sh`)
- [ ] Запущен `./deploy_greenplum.sh`
- [ ] Статус проверен (`./manage_greenplum.sh health`)
- [ ] Подключение проверено
- [ ] Кредиты скопированы из `.env.greenplum`

---

## 📅 ИНФОРМАЦИЯ

| Параметр | Значение |
|----------|----------|
| **Дата создания** | 27 ноября 2025 |
| **Версия** | 1.0 |
| **Статус** | ✅ Готово к использованию |
| **Платформа** | macOS, Linux, Windows (WSL2) |
| **Автор** | Автоматический скрипт развертывания |

---

## 🚀 НАЧНИТЕ ПРЯМО СЕЙЧАС

```bash
# 1. Убедитесь что Docker работает
docker ps

# 2. Развертите Greenplum
./deploy_greenplum.sh

# 3. Подключитесь к БД
./manage_greenplum.sh psql

# 4. Готово! 🎉
```

---

## 📖 Быстрые ссылки на документацию

- 🚀 **Быстрый старт**: `./QUICKSTART.sh`
- 📖 **Полное руководство**: `GREENPLUM_README.md`
- 💻 **SQL примеры**: `GREENPLUM_EXAMPLES.md`
- 🍎 **Setup на macOS**: `./MACOS_SETUP.sh`
- 📋 **Сводка**: `DEPLOYMENT_SUMMARY.md`

---

**Спасибо за использование этого набора скриптов! 🙏**

Все готово. Запустите `./deploy_greenplum.sh` для начала.

---

*Greenplum Single Node Docker Deployment Kit v1.0*
*27 ноября 2025*
