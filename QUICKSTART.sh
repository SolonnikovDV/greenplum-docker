#!/bin/bash

# ============================================================
# GREENPLUM DEPLOYMENT - QUICK START GUIDE
# ============================================================
# Дата: 27 ноября 2025
# Версия: 1.0
# ============================================================

cat << 'EOF'

╔══════════════════════════════════════════════════════════════════╗
║                                                                  ║
║         🚀 GREENPLUM DOCKER DEPLOYMENT - QUICK START 🚀         ║
║                                                                  ║
║                    PostgreSQL 9.4.26 Based                      ║
║                      Single Node Mode                           ║
║                                                                  ║
╚══════════════════════════════════════════════════════════════════╝

📋 ШАГ 1: ПОДГОТОВКА
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Убедитесь, что Docker установлен и работает:
   $ docker --version
   $ docker ps

2. Убедитесь, что Docker Compose установлен:
   $ docker-compose --version

3. Проверьте, что у вас есть достаточно ресурсов:
   - Минимум 4GB оперативной памяти
   - Минимум 10GB свободного места на диске


📋 ШАГ 2: РАЗВЕРТЫВАНИЕ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Запустите скрипт развертывания:

   $ ./deploy_greenplum.sh

Этот скрипт автоматически:
✓ Проверит предварительные условия
✓ Загрузит образ Greenplum
✓ Создаст контейнер
✓ Инициализирует БД
✓ Проверит подключение
✓ Выведет учетные данные

Ожидаемое время: 3-5 минут


📋 ШАГ 3: ПРОВЕРКА СТАТУСА
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Проверьте здоровье БД:

   $ ./manage_greenplum.sh health
   ✓ Greenplum работает и готов к подключению


📋 ШАГ 4: ПОДКЛЮЧЕНИЕ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Вариант 1 - Через утилиту управления:
   $ ./manage_greenplum.sh psql

Вариант 2 - Прямое подключение:
   $ psql -h localhost -p 5432 -U gpadmin -d postgres

Вариант 3 - Через Docker:
   $ docker exec -it greenplum-singlenode psql -U gpadmin -d postgres

Пароль: gpadmin


💾 УЧЕТНЫЕ ДАННЫЕ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Все учетные данные сохранены в файле: .env.greenplum

   HOST=localhost
   PORT=5432
   DATABASE=postgres
   MASTER_USER=gpadmin
   MASTER_PASSWORD=gpadmin


⚙️ УПРАВЛЕНИЕ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Остановить:
   $ ./manage_greenplum.sh stop
   $ docker-compose stop

Запустить:
   $ ./manage_greenplum.sh start
   $ docker-compose start

Перезагрузить:
   $ ./manage_greenplum.sh restart
   $ docker-compose restart

Логи:
   $ ./manage_greenplum.sh logs
   $ docker-compose logs -f

Статус:
   $ ./manage_greenplum.sh status
   $ docker ps

Удалить (⚠️ удаляет данные):
   $ ./manage_greenplum.sh clean
   $ docker-compose down -v


📚 ПРИМЕРЫ КОМАНД
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

# Создать БД
$ docker exec greenplum-singlenode psql -U gpadmin -d postgres \
  -c "CREATE DATABASE my_database;"

# Выполнить SQL файл
$ docker exec -i greenplum-singlenode psql -U gpadmin -d postgres \
  < your_script.sql

# Резервная копия
$ docker exec greenplum-singlenode pg_dump -U gpadmin -d postgres \
  > backup.sql

# Восстановление
$ docker exec -i greenplum-singlenode psql -U gpadmin -d postgres \
  < backup.sql

# Версия
$ ./manage_greenplum.sh version


📄 ДОКУМЕНТАЦИЯ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📖 Полное руководство:          GREENPLUM_README.md
💻 Примеры SQL команд:           GREENPLUM_EXAMPLES.md
⚙️ Конфиг Docker:               docker-compose.yml
🔧 Скрипт развертывания:        deploy_greenplum.sh
🎮 Скрипт управления:            manage_greenplum.sh


⚠️ РЕШЕНИЕ ПРОБЛЕМ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Проблема: "Port 5432 already in use"
Решение: 
  1. Остановить другой процесс на порту 5432
  2. Или изменить порт в docker-compose.yml

Проблема: "Not enough memory"
Решение:
  1. Увеличить памяти Docker Desktop (Preferences → Resources)
  2. Минимум 4GB рекомендуется

Проблема: "Container won't start"
Решение:
  1. Проверить логи: ./manage_greenplum.sh logs
  2. Удалить контейнер и начать заново: ./manage_greenplum.sh clean

Проблема: "Can't connect to database"
Решение:
  1. Проверить здоровье: ./manage_greenplum.sh health
  2. Проверить статус: ./manage_greenplum.sh status
  3. Подождать инициализации (может занять до 2 минут)


🎯 ТИПИЧНЫЙ WORKFLOW
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

# 1. Развернуть БД (первый раз)
./deploy_greenplum.sh

# 2. Скопировать учетные данные
cat .env.greenplum

# 3. Подключиться к БД
./manage_greenplum.sh psql

# 4. В psql выполнить команды
postgres=# CREATE DATABASE my_db;
postgres=# \c my_db
postgres=# CREATE TABLE users (id SERIAL PRIMARY KEY, name VARCHAR(100));
postgres=# \q

# 5. После работы остановить контейнер
./manage_greenplum.sh stop

# 6. Позже запустить контейнер
./manage_greenplum.sh start


💡 ПОЛЕЗНЫЕ СОВЕТЫ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Данные сохраняются между перезагрузками
2. Используйте ./manage_greenplum.sh для всех операций
3. Проверяйте логи при проблемах
4. Не забывайте делать резервные копии
5. Используйте .env.greenplum для кредов в приложениях


🆘 ПОМОЩЬ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Получить справку по командам:
   $ ./manage_greenplum.sh help

Просмотреть полную документацию:
   $ cat GREENPLUM_README.md

Посмотреть примеры:
   $ cat GREENPLUM_EXAMPLES.md


════════════════════════════════════════════════════════════════════
                        ✅ ВСЕ ГОТОВО!
════════════════════════════════════════════════════════════════════

Запустите: ./deploy_greenplum.sh

Вопросы? Смотрите документацию в GREENPLUM_README.md

════════════════════════════════════════════════════════════════════

EOF
