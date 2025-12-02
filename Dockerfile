# Dockerfile для Greenplum Single Node
# Использует официальный образ Greenplum с PostgreSQL 9.4.26

FROM pivotaldata/greenplum-db-ubuntu:5.29.0

LABEL maintainer="DevOps Team"
LABEL description="Greenplum Single Node Database (PostgreSQL 9.4.26)"
LABEL version="1.0"

# Переменные окружения
ENV PGDATA=/gpdata/master/gpsne-1
ENV MASTER_DATA_DIRECTORY=/gpdata/master/gpsne-1
ENV GPADMIN_PASSWORD=gpadmin
ENV POSTGRES_PASSWORD=gpadmin
ENV LOCALE=C

# Создание необходимых директорий
RUN mkdir -p /gpdata/primary /gpdata/master /var/log/greenplum && \
    chown -R gpadmin:gpadmin /gpdata /var/log/greenplum

# Установка дополнительных утилит (опционально)
RUN apt-get update && \
    apt-get install -y \
    curl \
    wget \
    vim \
    less \
    jq \
    && rm -rf /var/lib/apt/lists/*

# Копирование скриптов инициализации
COPY gpinitsystem_singlenode /gpconfigs/gpinitsystem_singlenode
RUN chown gpadmin:gpadmin /gpconfigs/gpinitsystem_singlenode && \
    chmod 644 /gpconfigs/gpinitsystem_singlenode

# Переключение на пользователя gpadmin
USER gpadmin

# Рабочая директория
WORKDIR /home/gpadmin

# Порт по умолчанию
EXPOSE 5432

# Проверка здоровья
HEALTHCHECK --interval=10s --timeout=5s --retries=10 --start-period=60s \
    CMD pg_isready -U gpadmin -h localhost || exit 1

# Команда запуска по умолчанию
CMD ["/bin/bash", "-c", "source /usr/local/greenplum-db/greenplum_path.sh && exec postgres"]
