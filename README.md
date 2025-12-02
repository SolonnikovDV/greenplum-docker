## СТРУКТУРА ПРОЕКТА

### ГЛАВНЫЕ СКРИПТЫ

| Раздел               | Файл / Путь                  | Описание                        |
|----------------------|------------------------------|----------------------------------|
| Главные скрипты      | deploy_greenplum.sh          | ЗАПУСТИТЬ ПЕРВЫМ!                |
|                      | manage_greenplum.sh          | Управление контейнером          |
|                      | QUICKSTART.sh                | Быстрый старт                    |
|                      | MACOS_SETUP.sh               | Для macOS                        |
| Конфигурация         | docker-compose.yml           | Docker Compose конфиг           |
|                      | Dockerfile                   | Dockerfile                       |
|                      | gpinitsystem_singlenode      | Конфиг Greenplum                 |
| Учётные данные       | .env.greenplum               | Кредиты подключения              |
| Документация         | 00_SUMMARY.md                | Резюме проекта                   |
|                      | README.md                    | Главное руководство (14 KB)      |
|                      | GREENPLUM_README.md          | Полное описание (7.7 KB)         |
|                      | GREENPLUM_EXAMPLES.md        | SQL примеры (5.5 KB)             |
| Директории           | init-scripts/                | Скрипты инициализации БД         |
|                      | init-scripts/init-db.sh      | Исполняемый скрипт               |


### УЧЕТНЫЕ ДАННЫЕ ДЛЯ ПОДКЛЮЧЕНИЯ

Все сохранено в файле `.env.greenplum`

| Параметр            | Значение                                                   |
|---------------------|------------------------------------------------------------|
| `HOST`              | `localhost`                                                |
| `PORT`              | `5432`                                                     |
| `DATABASE`          | `postgres`                                                 |
| `MASTER_USER`       | `gpadmin`                                                  |
| `MASTER_PASSWORD`   | `gpadmin`                                                  |
| `CONNECTION_STRING` | `postgresql://gpadmin:gpadmin@localhost:5432/postgres`     |

#### Смена пароля 

```bash
docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "ALTER USER gpadmin WITH PASSWORD 'secure_password';"
  ```

### ОСНОВНЫЕ КОМАНДЫ
#### Управление контейнером

```bash
./manage_greenplum.sh start
./manage_greenplum.sh stop
./manage_greenplum.sh restart
```

#### Информация

```bash
./manage_greenplum.sh status
./manage_greenplum.sh health
./manage_greenplum.sh version
./manage_greenplum.sh info
./manage_greenplum.sh logs
```

#### Работа с БД

```bash
./manage_greenplum.sh psql
```

#### Справка и очистка

```bash
./manage_greenplum.sh help
./manage_greenplum.sh clean
```

 ### cХАРАКТЕРИСТИКИ РАЗВЕРТЫВАНИЯ

| Параметр                | Значение                                   |
|-------------------------|---------------------------------------------|
| Greenplum Version       | 5.29.0                                      |
| PostgreSQL Version      | 9.4.26                                      |
| Режим развертывания     | Single Node (Singlenode)                    |
| Платформа               | Docker                                      |
| ОС контейнера           | Ubuntu                                      |
| Порт                    | 5432                                        |
| Пользователь            | gpadmin                                     |
| Пароль                  | gpadmin                                     |
| Хранилище данных        | Docker Volume (greenplum_data)              |
| Хранилище логов         | Docker Volume (greenplum_logs)              |
| Проверка здоровья       | Автоматическая каждые 10 секунд             |
| Перезапуск контейнера   | Автоматический при сбое                     |


### Требования

#### Минимум
| Требование | Значение |
|-----------|----------|
| Docker | Установлен и работает |
| Docker Compose | v3.8+ |
| Оперативная память | 4 GB |
| Свободное место | 10 GB |

#### Рекомендуется
| Требование | Значение |
|-----------|----------|
| Оперативная память | 8 GB |
| Свободное место | 20 GB |
| Интернет | Для загрузки образа |


### СПОСОБЫ ПОДКЛЮЧЕНИЯ К БД
#### Способ 1 (лучший)

```bash
./manage_greenplum.sh psql
```

#### Способ 2 (через psql)

```bash
psql -h localhost -p 5432 -U gpadmin -d postgres
```
Пароль: `gpadmin`

#### Способ 3 (через Docker)

```bash
docker exec -it greenplum-singlenode psql -U gpadmin -d postgres
```

#### Способ 4 (строка подключения)

```bash
postgresql://gpadmin:gpadmin@localhost:5432/postgres
```

#### Способ 5 (приложения)

Используйте файл `.env.greenplum`

### ПРИМЕРЫ ИСПОЛЬЗОВАНИЯ
#### Создать базу:

```bash
docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "CREATE DATABASE my_database;"
  ```

#### Выполнить SQL файл:

```bash
docker exec -i greenplum-singlenode psql -U gpadmin -d postgres \
  < my_script.sql
  ```

#### Резервная копия:

```bash
docker exec greenplum-singlenode pg_dump -U gpadmin -d postgres \
  > backup_$(date +%Y%m%d).sql
  ```

#### Восстановление:

```bash
docker exec -i greenplum-singlenode psql -U gpadmin -d postgres \
  < backup_20251127.sql
  ```

#### Получить версию:

```bash
./manage_greenplum.sh version
```

#### Проверить здоровье:
./manage_greenplum.sh health

#### Логи:

```bash
docker-compose logs -f
```
