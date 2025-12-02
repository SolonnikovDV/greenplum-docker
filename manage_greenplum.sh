#!/bin/bash

#=============================================================================
# Greenplum Management Script
# Описание: Утилита для управления Greenplum контейнером
#=============================================================================

CONTAINER_NAME="greenplum-singlenode"
ENV_FILE=".env.greenplum"

show_help() {
    cat << EOF
Greenplum Management Commands:

  ./manage_greenplum.sh start          - Запустить контейнер
  ./manage_greenplum.sh stop           - Остановить контейнер
  ./manage_greenplum.sh restart        - Перезагрузить контейнер
  ./manage_greenplum.sh status         - Показать статус контейнера
  ./manage_greenplum.sh logs           - Показать логи контейнера
  ./manage_greenplum.sh psql           - Подключиться к БД (psql)
  ./manage_greenplum.sh clean          - Удалить контейнер и данные
  ./manage_greenplum.sh info           - Показать информацию для подключения
  ./manage_greenplum.sh health         - Проверить здоровье БД
  ./manage_greenplum.sh version        - Показать версию Greenplum

EOF
}

check_container_exists() {
    if ! docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
        echo "Контейнер $CONTAINER_NAME не найден. Сначала запустите deploy_greenplum.sh"
        exit 1
    fi
}

cmd_start() {
    echo "Запуск контейнера $CONTAINER_NAME..."
    docker-compose start
    sleep 3
    docker ps --filter "name=$CONTAINER_NAME" --format "table {{.Names}}\t{{.Status}}"
}

cmd_stop() {
    echo "Остановка контейнера $CONTAINER_NAME..."
    docker-compose stop
    docker ps -a --filter "name=$CONTAINER_NAME" --format "table {{.Names}}\t{{.Status}}"
}

cmd_restart() {
    echo "Перезагрузка контейнера $CONTAINER_NAME..."
    docker-compose restart
    sleep 3
    docker ps --filter "name=$CONTAINER_NAME" --format "table {{.Names}}\t{{.Status}}"
}

cmd_status() {
    echo "Статус контейнера:"
    docker ps -a --filter "name=$CONTAINER_NAME" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
}

cmd_logs() {
    echo "Логи контейнера (последние 100 строк):"
    docker-compose logs --tail=100
}

cmd_psql() {
    check_container_exists
    echo "Подключение к Greenplum..."
    docker exec -it $CONTAINER_NAME psql -U gpadmin -d postgres
}

cmd_clean() {
    echo "⚠️  Внимание! Это удалит контейнер и все данные."
    read -p "Вы уверены? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Удаление контейнера и данных..."
        docker-compose down -v
        echo "Контейнер и данные удалены"
    else
        echo "Отменено"
    fi
}

cmd_info() {
    if [ -f "$ENV_FILE" ]; then
        echo "Информация для подключения из файла $ENV_FILE:"
        echo "==========================================="_
        cat "$ENV_FILE" | grep -v "^#" | grep -v "^$"
        echo "==========================================="
    else
        echo "Файл $ENV_FILE не найден"
    fi
}

cmd_health() {
    check_container_exists
    echo "Проверка здоровья Greenplum..."
    if docker exec $CONTAINER_NAME pg_isready -U gpadmin -h localhost > /dev/null 2>&1; then
        echo "✓ Greenplum работает и готов к подключению"
        return 0
    else
        echo "✗ Greenplum недоступен"
        return 1
    fi
}

cmd_version() {
    check_container_exists
    echo "Версия Greenplum/PostgreSQL:"
    docker exec $CONTAINER_NAME psql -U gpadmin -d postgres -c "SELECT version();"
}

# Основной обработчик команд
case "${1:-help}" in
    start)
        cmd_start
        ;;
    stop)
        cmd_stop
        ;;
    restart)
        cmd_restart
        ;;
    status)
        cmd_status
        ;;
    logs)
        cmd_logs
        ;;
    psql)
        cmd_psql
        ;;
    clean)
        cmd_clean
        ;;
    info)
        cmd_info
        ;;
    health)
        cmd_health
        ;;
    version)
        cmd_version
        ;;
    help|-h|--help)
        show_help
        ;;
    *)
        echo "Неизвестная команда: $1"
        show_help
        exit 1
        ;;
esac
