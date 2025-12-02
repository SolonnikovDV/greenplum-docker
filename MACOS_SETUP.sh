#!/bin/bash

# ============================================================
# macOS SPECIFIC DEPLOYMENT INSTRUCTIONS
# ============================================================
# Greenplum Single Node Docker Deployment
# macOS: Monterey, Ventura, Sonoma (Intel & Apple Silicon)
# ============================================================

cat << 'EOF'

╔════════════════════════════════════════════════════════════════════╗
║                                                                    ║
║     🍎 GREENPLUM DEPLOYMENT для macOS 🍎                          ║
║                                                                    ║
║     Версия: PostgreSQL 9.4.26 / Greenplum 5.29.0                  ║
║     Режим: Single Node Docker                                     ║
║                                                                    ║
╚════════════════════════════════════════════════════════════════════╝


📋 ШАГ 1: УСТАНОВКА ПРЕДВАРИТЕЛЬНЫХ УСЛОВИЙ
════════════════════════════════════════════════════════════════════

1.1 Установите Docker Desktop для macOS:

    ➜ Посетите: https://www.docker.com/products/docker-desktop
    ➜ Скачайте версию для вашего процессора:
      • Intel: Docker Desktop for Mac (Intel)
      • Apple Silicon (M1/M2/M3): Docker Desktop for Mac (Apple Silicon)
    ➜ Установите как обычное приложение
    ➜ Запустите Docker из Applications → Docker

1.2 Проверьте установку:

    $ docker --version
    # Ожидается: Docker version X.X.X

    $ docker-compose --version
    # Ожидается: Docker Compose version X.X.X

1.3 Проверьте, что Docker запущен:

    $ docker ps
    # Если работает, выведет список контейнеров (может быть пусто)


📋 ШАГ 2: НАСТРОЙКА ПАМЯТИ И РЕСУРСОВ
════════════════════════════════════════════════════════════════════

Greenplum требует достаточно памяти. Выполните следующее:

2.1 Откройте Docker Desktop
    - Нажмите на значок Docker в меню (⌘+пробел, введите Docker)

2.2 Перейдите в Preferences (⚙️)
    - Нажмите на значок в верхнем левом углу

2.3 Выберите Resources

2.4 Установите следующие значения:
    • Memory (Память): 8 GB (рекомендуется)
      Минимум: 4 GB
    • Swap: 2 GB
    • Disk image size: 50 GB

2.5 Нажмите Apply & Restart

⏳ Подождите пока Docker перезагрузится (это может занять 2-3 минуты)


📋 ШАГ 3: ПОДГОТОВКА РАБОЧЕЙ ДИРЕКТОРИИ
════════════════════════════════════════════════════════════════════

3.1 Откройте Terminal (⌘+пробел, введите Terminal)

3.2 Перейдите в директорию проекта:

    $ cd /Users/dmitrysolonnikov/PycharmProjects/aum_test

3.3 Проверьте наличие всех файлов:

    $ ls -la | grep -E "(docker-compose|deploy_greenplum|manage_greenplum|.env.greenplum)"

    Должны быть файлы:
    ✓ docker-compose.yml
    ✓ deploy_greenplum.sh
    ✓ manage_greenplum.sh
    ✓ .env.greenplum
    ✓ GREENPLUM_README.md


📋 ШАГ 4: РАЗВЕРТЫВАНИЕ
════════════════════════════════════════════════════════════════════

4.1 В Terminal выполните команду:

    $ ./deploy_greenplum.sh

    Скрипт выполнит:
    ✓ Проверку Docker и Docker Compose
    ✓ Очистку существующих контейнеров
    ✓ Загрузку образа Greenplum (это займет время)
    ✓ Создание и запуск контейнера
    ✓ Инициализацию БД (это займет 1-2 минуты)
    ✓ Проверку подключения
    ✓ Вывод учетных данных

4.2 Ожидайте завершения (5-10 минут в зависимости от интернета)

⚠️ На macOS с Apple Silicon может потребоваться больше времени на эмуляцию

4.3 При успехе увидите сообщение:
    ✓ Greenplum готов к подключению
    ✓ Информацию для подключения
    ✓ Полезные команды


📋 ШАГ 5: ПРОВЕРКА ПОДКЛЮЧЕНИЯ
════════════════════════════════════════════════════════════════════

5.1 Проверьте статус контейнера:

    $ ./manage_greenplum.sh status
    
    Ожидается вывод:
    greenplum-singlenode   Up X minutes   0.0.0.0:5432->5432/tcp

5.2 Проверьте здоровье БД:

    $ ./manage_greenplum.sh health
    
    Ожидается:
    ✓ Greenplum работает и готов к подключению

5.3 Просмотрите информацию подключения:

    $ ./manage_greenplum.sh info
    
    Ожидается вывод с кредами


📋 ШАГ 6: ПОДКЛЮЧЕНИЕ К БД
════════════════════════════════════════════════════════════════════

Вариант 1 - Через утилиту управления (рекомендуется):

    $ ./manage_greenplum.sh psql

Вариант 2 - Прямое подключение:

    $ psql -h localhost -p 5432 -U gpadmin -d postgres
    # Password: gpadmin

Вариант 3 - Через Docker:

    $ docker exec -it greenplum-singlenode psql -U gpadmin -d postgres


📋 ШАГ 7: ПРИМЕРЫ ИСПОЛЬЗОВАНИЯ
════════════════════════════════════════════════════════════════════

7.1 Создание новой БД в PostgreSQL:

    postgres=# CREATE DATABASE my_database;
    postgres=# \c my_database

7.2 Выполнение SQL файла:

    $ docker exec -i greenplum-singlenode psql -U gpadmin -d postgres < your_script.sql

7.3 Резервная копия:

    $ docker exec greenplum-singlenode pg_dump -U gpadmin -d postgres > backup.sql

7.4 Восстановление:

    $ docker exec -i greenplum-singlenode psql -U gpadmin -d postgres < backup.sql


⚙️ УПРАВЛЕНИЕ НА macOS
════════════════════════════════════════════════════════════════════

Остановить Greenplum (данные сохранятся):
    $ ./manage_greenplum.sh stop
    или
    $ docker-compose stop

Запустить Greenplum:
    $ ./manage_greenplum.sh start
    или
    $ docker-compose start

Перезагрузить:
    $ ./manage_greenplum.sh restart

Просмотреть логи (100 последних строк):
    $ ./manage_greenplum.sh logs

Удалить контейнер и ВСЕ ДАННЫЕ (⚠️):
    $ ./manage_greenplum.sh clean
    или
    $ docker-compose down -v

Проверить версию:
    $ ./manage_greenplum.sh version


💡 СПЕЦИФИКА macOS
════════════════════════════════════════════════════════════════════

Intel vs Apple Silicon:

    Intel (Intel Core i7/i9):
    • Полная совместимость
    • Быстрое выполнение
    • Используется x86_64 архитектура

    Apple Silicon (M1/M2/M3/M4):
    • Требуется эмуляция x86_64 (arm64)
    • Может быть медленнее, но работает хорошо
    • Требует больше оперативной памяти

Оптимизация памяти на macOS:

    • Закройте ненужные приложения
    • Дайте Docker минимум 8GB памяти
    • Используйте Activity Monitor для мониторинга

Общие файлы на macOS:

    Docker Desktop конфиги:
    ~/.docker/config.json

    Docker volumes (данные):
    ~/Library/Containers/com.docker.docker/Data/vms/0/

    Docker logs:
    ~/.docker/daemon.log


🔐 УЧЕТНЫЕ ДАННЫЕ
════════════════════════════════════════════════════════════════════

По умолчанию используются:

    Host:        localhost
    Port:        5432
    User:        gpadmin
    Password:    gpadmin
    Database:    postgres

Все сохранено в: .env.greenplum


⚠️ РЕШЕНИЕ ПРОБЛЕМ НА macOS
════════════════════════════════════════════════════════════════════

Проблема: "Command not found: docker"
Решение:
    • Убедитесь что Docker Desktop установлен
    • Убедитесь что Docker запущен (значок в меню)
    • Перезагрузитесь

Проблема: "Cannot connect to Docker daemon"
Решение:
    • Откройте Docker Desktop из Applications
    • Подождите пока оно полностью загрузится
    • Проверьте статус через меню

Проблема: "No space left on device"
Решение:
    • Увеличьте "Disk image size" в Docker Preferences
    • Удалите старые контейнеры: docker-compose down -v
    • Очистите Docker: docker system prune -a

Проблема: "Out of memory"
Решение:
    • Увеличьте память в Docker Desktop → Preferences → Resources
    • Рекомендуется минимум 8GB

Проблема: "Port 5432 already in use"
Решение:
    • Найдите процесс: lsof -i :5432
    • Остановите его или используйте другой порт
    • Измените порт в docker-compose.yml

Проблема: "Container won't start"
Решение:
    • Проверьте логи: ./manage_greenplum.sh logs
    • Удалите контейнер: ./manage_greenplum.sh clean
    • Начните заново: ./deploy_greenplum.sh

Проблема: "Very slow on Apple Silicon"
Решение:
    • Это нормально (эмуляция x86_64)
    • Дайте больше памяти Docker
    • Используйте SSD для лучшей производительности


📚 ДОКУМЕНТАЦИЯ
════════════════════════════════════════════════════════════════════

Доступные файлы документации:

    GREENPLUM_README.md      - Полное руководство
    GREENPLUM_EXAMPLES.md    - Примеры SQL команд
    DEPLOYMENT_SUMMARY.md    - Сводка развертывания
    QUICKSTART.sh            - Быстрый старт

Просмотр:
    $ cat GREENPLUM_README.md
    или
    $ less GREENPLUM_README.md


🎯 ТИПИЧНЫЙ WORKFLOW НА macOS
════════════════════════════════════════════════════════════════════

# День 1 - Развертывание
1. Установить Docker Desktop
2. Выполнить: ./deploy_greenplum.sh
3. Проверить: ./manage_greenplum.sh health
4. Подключиться: ./manage_greenplum.sh psql

# День 2+ - Использование
1. Открыть Terminal
2. Перейти в директорию
3. Подключиться: ./manage_greenplum.sh psql
4. Работать с БД
5. Выход: ./manage_greenplum.sh stop

# Удаление
1. Остановить: ./manage_greenplum.sh stop
2. Удалить: ./manage_greenplum.sh clean


💫 ПОЛЕЗНЫЕ ГОРЯЧИЕ КЛАВИШИ MACOS
════════════════════════════════════════════════════════════════════

⌘+пробел           - Spotlight (быстро найти Terminal, Docker)
⌘+C                - Остановить команду в Terminal
⌘+V                - Вставить
⌘+K                - Очистить экран Terminal
⌘+D                - Закрыть tab Terminal
⌘+T                - Новый tab Terminal


🆘 ПОЛУЧИТЬ ПОМОЩЬ
════════════════════════════════════════════════════════════════════

Справка по командам:
    $ ./manage_greenplum.sh help

Просмотр логов развертывания:
    $ cat greenplum_deployment.log

Посмотреть логи контейнера:
    $ docker-compose logs

Получить информацию о Docker:
    $ docker info

Список контейнеров:
    $ docker ps -a

Статус сервиса:
    $ ./manage_greenplum.sh status


════════════════════════════════════════════════════════════════════
                        ✅ ГОТОВО!

Следуйте инструкциям выше для развертывания Greenplum на macOS

Первый запуск:
    $ ./deploy_greenplum.sh

════════════════════════════════════════════════════════════════════

Дата: 27 ноября 2025
Версия: 1.0
Платформа: macOS (Intel & Apple Silicon)

════════════════════════════════════════════════════════════════════

EOF
