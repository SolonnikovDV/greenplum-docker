#!/bin/bash

#=============================================================================
# Greenplum Docker Single Node Deployment Script
# Версия: 1.0
# Описание: Развертывает Greenplum 9.4.26 в Docker контейнере в режиме singlenode
# Дата: 27 ноября 2025
#=============================================================================

set -e

# Цвета для вывода
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Переменные
DOCKER_COMPOSE_FILE="docker-compose.yml"
ENV_FILE=".env.greenplum"
CONTAINER_NAME="greenplum-singlenode"
LOG_FILE="greenplum_deployment.log"

#=============================================================================
# Функции
#=============================================================================

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1" | tee -a "$LOG_FILE"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1" | tee -a "$LOG_FILE"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1" | tee -a "$LOG_FILE"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1" | tee -a "$LOG_FILE"
}

print_header() {
    echo "" | tee -a "$LOG_FILE"
    echo "============================================" | tee -a "$LOG_FILE"
    echo "$1" | tee -a "$LOG_FILE"
    echo "============================================" | tee -a "$LOG_FILE"
}

check_prerequisites() {
    print_header "Проверка предварительных условий"
    
    # Проверка Docker
    if ! command -v docker &> /dev/null; then
        log_error "Docker не установлен. Пожалуйста, установите Docker."
        exit 1
    fi
    log_success "Docker установлен"
    
    # Проверка Docker Compose
    if ! command -v docker-compose &> /dev/null; then
        log_error "Docker Compose не установлен. Пожалуйста, установите Docker Compose."
        exit 1
    fi
    log_success "Docker Compose установлен"
    
    # Проверка файлов конфигурации
    if [ ! -f "$DOCKER_COMPOSE_FILE" ]; then
        log_error "Файл $DOCKER_COMPOSE_FILE не найден!"
        exit 1
    fi
    log_success "Конфиг docker-compose.yml найден"
    
    if [ ! -f "$ENV_FILE" ]; then
        log_error "Файл $ENV_FILE не найден!"
        exit 1
    fi
    log_success "Файл с учетными данными найден"
}

cleanup_existing() {
    print_header "Очистка существующих контейнеров"
    
    if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
        log_warning "Контейнер $CONTAINER_NAME уже существует. Удаляем..."
        docker-compose down -v 2>/dev/null || true
        log_success "Контейнер удален"
    else
        log_info "Существующие контейнеры не найдены"
    fi
}

deploy_greenplum() {
    print_header "Развертывание Greenplum в Docker"
    
    log_info "Загрузка образа Greenplum..."
    docker-compose pull
    
    log_info "Запуск контейнера..."
    docker-compose up -d
    
    log_success "Контейнер запущен"
}

wait_for_readiness() {
    print_header "Ожидание готовности Greenplum"
    
    local max_attempts=60
    local attempt=0
    
    while [ $attempt -lt $max_attempts ]; do
        if docker-compose exec -T greenplum pg_isready -U gpadmin > /dev/null 2>&1; then
            log_success "Greenplum готов к подключению!"
            return 0
        fi
        
        attempt=$((attempt + 1))
        log_info "Попытка $attempt/$max_attempts. Ожидание инициализации Greenplum..."
        sleep 2
    done
    
    log_error "Greenplum не инициализировался в течение 2 минут"
    return 1
}

verify_connection() {
    print_header "Проверка подключения"
    
    log_info "Тестирование подключения к Greenplum..."
    
    if docker exec $CONTAINER_NAME psql -U gpadmin -d postgres -c "SELECT version();" > /tmp/gp_version.txt 2>&1; then
        log_success "Подключение успешно!"
        log_info "Версия Greenplum:"
        docker exec $CONTAINER_NAME psql -U gpadmin -d postgres -c "SELECT version();"
    else
        log_error "Не удалось подключиться к Greenplum"
        return 1
    fi
}

show_connection_info() {
    print_header "Информация для подключения"
    
    echo "" | tee -a "$LOG_FILE"
    echo "Host:          localhost" | tee -a "$LOG_FILE"
    echo "Port:          5432" | tee -a "$LOG_FILE"
    echo "User:          gpadmin" | tee -a "$LOG_FILE"
    echo "Password:      gpadmin" | tee -a "$LOG_FILE"
    echo "Database:      postgres" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
    echo "Команда подключения через psql:" | tee -a "$LOG_FILE"
    echo "psql -h localhost -p 5432 -U gpadmin -d postgres" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
    echo "Или через Docker контейнер:" | tee -a "$LOG_FILE"
    echo "docker exec -it $CONTAINER_NAME psql -U gpadmin -d postgres" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
    echo "Все учетные данные сохранены в файле: $ENV_FILE" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
}

show_usage_commands() {
    print_header "Полезные команды"
    
    echo "Остановить контейнер:" | tee -a "$LOG_FILE"
    echo "  docker-compose stop" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
    echo "Запустить контейнер:" | tee -a "$LOG_FILE"
    echo "  docker-compose start" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
    echo "Просмотреть логи:" | tee -a "$LOG_FILE"
    echo "  docker-compose logs -f" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
    echo "Удалить контейнер и данные:" | tee -a "$LOG_FILE"
    echo "  docker-compose down -v" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
}

#=============================================================================
# Главная программа
#=============================================================================

main() {
    # Инициализация логирования
    echo "Начало развертывания Greenplum: $(date)" > "$LOG_FILE"
    
    echo ""
    echo -e "${BLUE}╔════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║     Greenplum Single Node Docker Deployment Script              ║${NC}"
    echo -e "${BLUE}║     Версия: 1.0                                                ║${NC}"
    echo -e "${BLUE}║     Postgres: 9.4.26                                            ║${NC}"
    echo -e "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    # Выполнение шагов развертывания
    check_prerequisites
    cleanup_existing
    deploy_greenplum
    wait_for_readiness
    verify_connection
    show_connection_info
    show_usage_commands
    
    print_header "Развертывание завершено успешно!"
    log_success "Greenplum Single Node готов к использованию"
    
    echo ""
    echo "Логи развертывания сохранены в: $LOG_FILE" | tee -a "$LOG_FILE"
    echo ""
}

# Обработка ошибок
trap 'log_error "Скрипт прерван"; exit 1' INT TERM

# Запуск главной программы
main
