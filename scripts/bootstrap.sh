#!/usr/bin/env bash
# One-click Greenplum stand: Docker checks, .env dialog, start + migrate + smoke.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAND_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
ENV_FILE="${STAND_DIR}/.env"
ENV_EXAMPLE="${STAND_DIR}/.env.example"
COMPOSE_PROJECT="dev-stands"
STANDS_DIR="${STAND_DIR}/stands"
PRIMARY_CONTAINER="dev_stand_greenplum"
PRIMARY_SERVICE="greenplum"
PRIMARY_PORT="15432"

USE_DEFAULTS=0
CREATE_NEW_STAND=0
GP_SERVICE_NAME="${PRIMARY_SERVICE}"

usage() {
  cat <<'EOF'
Usage: bash scripts/bootstrap.sh [--defaults]

  Проверяет Docker, настраивает .env и поднимает Greenplum-стенд.

  --defaults   без диалога: взять значения из .env (или .env.example)
  -h, --help   эта справка

Диалог (Enter = значение по умолчанию):
  GP_DATABASE              хостовые скрипты (wait_ready / smoke / psql)
  GP_USER
  GP_PASSWORD              ввод скрыт
  GREENPLUM_DEPLOYMENT     закрытый список: singlenode | master | segment
  GREENPLUM_DATABASE_NAME  API образа woblerr; по умолчанию = GP_DATABASE
  GP_CONTAINER_NAME        при занятом имени: reuse или новый стенд + volume
  GP_HOST_PORT             назначается сам, если 15432 занят
EOF
}

env_get() {
  local key="$1"
  local file="$2"
  local line=""
  [[ -f "${file}" ]] || return 0
  line="$(grep -E "^${key}=" "${file}" | tail -1 || true)"
  [[ -n "${line}" ]] || return 0
  local value="${line#*=}"
  if [[ "${value}" == \'*\' || "${value}" == \"*\" ]]; then
    value="${value:1:${#value}-2}"
  fi
  printf '%s' "${value}"
}

load_default() {
  local key="$1"
  local fallback="$2"
  local value=""
  value="$(env_get "${key}" "${ENV_FILE}")"
  if [[ -z "${value}" ]]; then
    value="$(env_get "${key}" "${ENV_EXAMPLE}")"
  fi
  if [[ -z "${value}" ]]; then
    value="${fallback}"
  fi
  printf '%s' "${value}"
}

env_quote() {
  local value="$1"
  if [[ "${value}" =~ [^A-Za-z0-9_./:-] ]]; then
    value="${value//\'/\'\\\'\'}"
    printf "'%s'" "${value}"
  else
    printf '%s' "${value}"
  fi
}

yaml_single_quote() {
  local value="$1"
  value="${value//\'/\'\'}"
  printf "'%s'" "${value}"
}

upsert_env() {
  local key="$1"
  local value="$2"
  local quoted
  quoted="$(env_quote "${value}")"
  local tmp
  tmp="$(mktemp)"
  if [[ -f "${ENV_FILE}" ]] && grep -qE "^${key}=" "${ENV_FILE}"; then
    awk -v k="${key}" -v v="${quoted}" '
      $0 ~ "^" k "=" { print k "=" v; next }
      { print }
    ' "${ENV_FILE}" > "${tmp}"
    mv "${tmp}" "${ENV_FILE}"
  else
    rm -f "${tmp}"
    printf '%s=%s\n' "${key}" "${quoted}" >> "${ENV_FILE}"
  fi
}

prompt_value() {
  local prompt="$1"
  local default="$2"
  local input=""
  if [[ -n "${default}" ]]; then
    read -r -p "${prompt} [${default}]: " input </dev/tty
  else
    read -r -p "${prompt}: " input </dev/tty
  fi
  if [[ -z "${input}" ]]; then
    input="${default}"
  fi
  printf '%s' "${input}"
}

prompt_password() {
  local default="$1"
  local pass1=""
  local pass2=""
  echo -n "GP_PASSWORD [скрыт, Enter = оставить текущий]: " >/dev/tty
  read -r -s pass1 </dev/tty
  echo >/dev/tty
  if [[ -z "${pass1}" ]]; then
    printf '%s' "${default}"
    return
  fi
  echo -n "GP_PASSWORD повтор: " >/dev/tty
  read -r -s pass2 </dev/tty
  echo >/dev/tty
  if [[ "${pass1}" != "${pass2}" ]]; then
    echo "Пароли не совпадают." >&2
    exit 1
  fi
  printf '%s' "${pass1}"
}

is_valid_deployment() {
  case "$1" in
    singlenode|master|segment) return 0 ;;
    *) return 1 ;;
  esac
}

prompt_deployment() {
  local current="$1"
  local default_idx=1
  case "${current}" in
    singlenode) default_idx=1 ;;
    master) default_idx=2 ;;
    segment) default_idx=3 ;;
    *)
      current="singlenode"
      default_idx=1
      ;;
  esac

  local input=""
  while true; do
    cat >/dev/tty <<EOF
GREENPLUM_DEPLOYMENT (образ woblerr):
  1) singlenode   [рекомендуется для этого стенда]
  2) master
  3) segment
EOF
    read -r -p "Выбор [${default_idx}]: " input </dev/tty
    if [[ -z "${input}" ]]; then
      input="${current}"
    fi
    case "${input}" in
      1|singlenode)
        printf '%s' "singlenode"
        return 0
        ;;
      2|master)
        printf '%s' "master"
        return 0
        ;;
      3|segment)
        printf '%s' "segment"
        return 0
        ;;
      *)
        echo "Выберите 1/2/3 или singlenode/master/segment." >&2
        ;;
    esac
  done
}

warn_cluster_deployment() {
  local dep="$1"
  if [[ "${dep}" == "master" || "${dep}" == "segment" ]]; then
    echo "ВНИМАНИЕ: этот compose — один контейнер. ${dep} не соберёт полноценный кластер." >&2
  fi
}

container_exists() {
  docker inspect "$1" >/dev/null 2>&1
}

container_running() {
  [[ "$(docker inspect -f '{{.State.Running}}' "$1" 2>/dev/null || echo false)" == "true" ]]
}

up_one_stand() {
  local service="$1"
  local container="$2"

  if container_running "${container}"; then
    echo "Контейнер ${container} уже запущен — чужие объекты не трогаем."
    return 0
  fi

  if container_exists "${container}"; then
    echo "Контейнер ${container} есть, но остановлен — docker start (без recreate)."
    docker start "${container}"
    return 0
  fi

  local compose_file="${STAND_DIR}/docker-compose.yml"
  if [[ "${service}" != "${PRIMARY_SERVICE}" ]]; then
    compose_file="${STANDS_DIR}/${service}.yml"
  fi
  if [[ ! -f "${compose_file}" ]]; then
    echo "Нет compose-файла ${compose_file}" >&2
    return 1
  fi

  echo "docker compose -p ${COMPOSE_PROJECT} -f ${compose_file} up -d --no-deps ${service}"
  docker compose -p "${COMPOSE_PROJECT}" -f "${compose_file}" up -d --no-deps "${service}"
}

container_project() {
  docker inspect --format '{{index .Config.Labels "com.docker.compose.project"}}' "$1" 2>/dev/null || true
}

container_service() {
  docker inspect --format '{{index .Config.Labels "com.docker.compose.service"}}' "$1" 2>/dev/null || true
}

container_owner_kind() {
  local name="$1"
  if ! container_exists "${name}"; then
    printf '%s' "none"
    return 0
  fi
  local project=""
  project="$(container_project "${name}")"
  if [[ "${project}" == "${COMPOSE_PROJECT}" ]]; then
    printf '%s' "ours"
  else
    printf '%s' "foreign"
  fi
}

describe_container() {
  docker inspect --format 'name={{.Name}} status={{.State.Status}} project={{index .Config.Labels "com.docker.compose.project"}} service={{index .Config.Labels "com.docker.compose.service"}}' "$1" 2>/dev/null || true
}

container_host_port() {
  local name="$1"
  docker inspect --format '{{(index (index .HostConfig.PortBindings "5432/tcp") 0).HostPort}}' "${name}" 2>/dev/null || true
}

is_valid_container_name() {
  [[ "$1" =~ ^[a-zA-Z0-9][a-zA-Z0-9_.-]*$ ]]
}

is_valid_service_name() {
  [[ "$1" =~ ^[a-zA-Z][a-zA-Z0-9_]*$ ]]
}

sanitize_token() {
  local raw="$1"
  local out
  out="$(printf '%s' "${raw}" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/_/g; s/^_+//; s/_+$//')"
  if [[ -z "${out}" ]]; then
    out="stand"
  fi
  printf '%s' "${out}"
}

service_name_taken() {
  local svc="$1"
  if [[ "${svc}" == "${PRIMARY_SERVICE}" ]]; then
    return 0
  fi
  if [[ -f "${STANDS_DIR}/${svc}.yml" ]]; then
    return 0
  fi
  return 1
}

derive_service_name() {
  local container="$1"
  local token
  token="$(sanitize_token "${container}")"
  local svc="greenplum_${token}"
  if [[ "${svc}" == "${PRIMARY_SERVICE}" ]] || ! is_valid_service_name "${svc}"; then
    svc="greenplum_stand"
  fi
  local base="${svc}"
  local n=2
  while service_name_taken "${svc}"; do
    svc="${base}_${n}"
    n=$((n + 1))
  done
  printf '%s' "${svc}"
}

port_listening() {
  local port="$1"
  bash -c "echo >/dev/tcp/127.0.0.1/${port}" >/dev/null 2>&1
}

port_in_compose_fragments() {
  local port="$1"
  local f
  shopt -s nullglob
  for f in "${STANDS_DIR}"/*.yml; do
    if grep -qE "\"${port}:5432\"" "${f}"; then
      shopt -u nullglob
      return 0
    fi
  done
  shopt -u nullglob
  return 1
}

port_reserved() {
  local port="$1"
  if [[ "${port}" == "${PRIMARY_PORT}" ]] && container_exists "${PRIMARY_CONTAINER}"; then
    return 0
  fi
  if port_in_compose_fragments "${port}"; then
    return 0
  fi
  if port_listening "${port}"; then
    return 0
  fi
  return 1
}

suggest_free_port() {
  local port="${1:-15433}"
  while port_reserved "${port}"; do
    port=$((port + 1))
  done
  printf '%s' "${port}"
}

prompt_container_name() {
  local default="$1"
  local input=""
  while true; do
    if [[ -n "${default}" ]]; then
      read -r -p "GP_CONTAINER_NAME [${default}]: " input </dev/tty
    else
      read -r -p "GP_CONTAINER_NAME: " input </dev/tty
    fi
    if [[ -z "${input}" ]]; then
      input="${default}"
    fi
    if [[ -z "${input}" ]]; then
      echo "Укажите имя контейнера." >&2
      continue
    fi
    if is_valid_container_name "${input}"; then
      printf '%s' "${input}"
      return 0
    fi
    echo "Недопустимое имя контейнера. Используйте [a-zA-Z0-9][a-zA-Z0-9_.-]*" >&2
  done
}

prompt_reuse_or_new() {
  local name="$1"
  local service="$2"
  local input=""
  cat >/dev/tty <<EOF

Контейнер ${name} уже наш (группа ${COMPOSE_PROJECT}, сервис ${service}).
  r) переиспользовать существующий стенд (данные и volume как есть)
  n) новый стенд в группе: другое имя контейнера и свой volume
EOF
  while true; do
    read -r -p "Выбор [r]: " input </dev/tty
    if [[ -z "${input}" ]]; then
      input="r"
    fi
    case "${input}" in
      r|R|reuse)
        printf '%s' "r"
        return 0
        ;;
      n|N|new)
        printf '%s' "n"
        return 0
        ;;
      *)
        echo "Выберите r или n." >&2
        ;;
    esac
  done
}

warn_reuse_params() {
  local prev_db="$1"
  local prev_dep="$2"
  local new_db="$3"
  local new_dep="$4"
  if [[ "${new_db}" == "${prev_db}" && "${new_dep}" == "${prev_dep}" ]]; then
    echo "Переиспользуем существующий кластер (volume не трогаем)." >&2
    return 0
  fi
  cat >&2 <<EOF

ВНИМАНИЕ: GREENPLUM_DATABASE_NAME и GREENPLUM_DEPLOYMENT читаются образом только при первом init.
Смена '${prev_dep}/${prev_db}' → '${new_dep}/${new_db}' не применится к уже созданному кластеру.
Healthcheck может быть unhealthy. Volume не удаляем.
Чтобы поднять кластер с новыми параметрами — выберите новый стенд (другое имя + свой volume).
EOF
}

write_stand_fragment() {
  local service="$1"
  local container="$2"
  local port="$3"
  local volume_key="${service}_data"
  local dest="${STANDS_DIR}/${service}.yml"
  mkdir -p "${STANDS_DIR}"
  local image
  image="$(load_default GREENPLUM_IMAGE "woblerr/greenplum:6.27.1")"
  cat > "${dest}" <<EOF
services:
  ${service}:
    image: ${image}
    container_name: ${container}
    hostname: greenplum
    restart: unless-stopped
    environment:
      GREENPLUM_DEPLOYMENT: $(yaml_single_quote "${GREENPLUM_DEPLOYMENT}")
      GREENPLUM_DATABASE_NAME: $(yaml_single_quote "${GREENPLUM_DATABASE_NAME}")
      GREENPLUM_USER: $(yaml_single_quote "${GP_USER}")
      GREENPLUM_PASSWORD: $(yaml_single_quote "${GP_PASSWORD}")
      TZ: UTC
      MALLOC_ARENA_MAX: 1
    ports:
      - "${port}:5432"
    volumes:
      - ${volume_key}:/data
      - ./greenplum/init/configure_hba.sh:/docker-entrypoint-initdb.d/00_configure_hba.sh:ro
      - ./greenplum/init/configure_catalog.sh:/docker-entrypoint-initdb.d/01_configure_catalog.sh:ro
    healthcheck:
      test:
        [
          "CMD-SHELL",
          "su - gpadmin -c \\"source /usr/local/greenplum-db/greenplum_path.sh && psql -d ${GREENPLUM_DATABASE_NAME} -At -c 'select 1'\\" | grep -q 1",
        ]
      interval: 15s
      timeout: 15s
      retries: 20
      start_period: 180s

volumes:
  ${volume_key}:
EOF
  echo "Записан ${dest} (volume ${COMPOSE_PROJECT}_${volume_key}, порт ${port})." >&2
}

prepare_new_stand() {
  local container="$1"
  GP_SERVICE_NAME="$(derive_service_name "${container}")"
  if [[ "${USE_DEFAULTS}" -eq 1 ]]; then
    echo "Нельзя создать второй стенд в режиме --defaults. Запустите без --defaults." >&2
    exit 1
  fi
  local chosen
  chosen="$(suggest_free_port 15433)"
  if [[ "${chosen}" != "${PRIMARY_PORT}" ]] && port_reserved "${PRIMARY_PORT}"; then
    echo "Порт ${PRIMARY_PORT} занят — новому стенду назначен ${chosen}." >&2
  elif [[ "${chosen}" != "${GP_HOST_PORT}" ]]; then
    echo "Порт ${GP_HOST_PORT} занят — новому стенду назначен ${chosen}." >&2
  fi
  GP_HOST_PORT="${chosen}"
}

resolve_stand() {
  local name="$1"
  local kind=""
  local choice=""
  local svc=""
  CREATE_NEW_STAND=0
  GP_SERVICE_NAME="${PRIMARY_SERVICE}"

  while true; do
    kind="$(container_owner_kind "${name}")"
    case "${kind}" in
      none)
        if [[ "${CREATE_NEW_STAND}" -eq 1 ]]; then
          prepare_new_stand "${name}"
          GP_CONTAINER_NAME="${name}"
          return 0
        fi
        if container_exists "${PRIMARY_CONTAINER}"; then
          name="${PRIMARY_CONTAINER}"
          continue
        fi
        name="${PRIMARY_CONTAINER}"
        GP_SERVICE_NAME="${PRIMARY_SERVICE}"
        GP_HOST_PORT="${PRIMARY_PORT}"
        GP_CONTAINER_NAME="${name}"
        return 0
        ;;
      ours)
        svc="$(container_service "${name}")"
        if [[ -z "${svc}" ]]; then
          svc="${PRIMARY_SERVICE}"
        fi
        if [[ "${USE_DEFAULTS}" -eq 1 ]]; then
          echo "Контейнер ${name} уже наш (сервис ${svc}) — переиспользуем." >&2
          GP_SERVICE_NAME="${svc}"
          local hp
          hp="$(container_host_port "${name}")"
          if [[ -n "${hp}" ]]; then
            GP_HOST_PORT="${hp}"
          fi
          warn_reuse_params "${PREV_GP_DB}" "${PREV_GP_DEP}" "${GREENPLUM_DATABASE_NAME}" "${GREENPLUM_DEPLOYMENT}"
          GP_CONTAINER_NAME="${name}"
          return 0
        fi
        choice="$(prompt_reuse_or_new "${name}" "${svc}")"
        if [[ "${choice}" == "r" ]]; then
          GP_SERVICE_NAME="${svc}"
          local hp
          hp="$(container_host_port "${name}")"
          if [[ -n "${hp}" ]]; then
            GP_HOST_PORT="${hp}"
          fi
          warn_reuse_params "${PREV_GP_DB}" "${PREV_GP_DEP}" "${GREENPLUM_DATABASE_NAME}" "${GREENPLUM_DEPLOYMENT}"
          GP_CONTAINER_NAME="${name}"
          return 0
        fi
        CREATE_NEW_STAND=1
        echo "Новый стенд в группе ${COMPOSE_PROJECT}: своё имя, свой volume, свободный порт." >&2
        echo "Существующий контейнер и volume не трогаем." >&2
        name="$(prompt_container_name "")"
        ;;
      foreign)
        echo >&2
        echo "Имя контейнера '${name}' занято чужим объектом:" >&2
        describe_container "${name}" >&2
        if [[ "${USE_DEFAULTS}" -eq 1 ]]; then
          echo "Запустите без --defaults и смените GP_CONTAINER_NAME (новый стенд + свой volume)." >&2
          exit 1
        fi
        CREATE_NEW_STAND=1
        name="$(prompt_container_name "")"
        ;;
    esac
  done
}

note_compose_group() {
  if docker compose ls -a --format '{{.Name}}' 2>/dev/null | grep -qx "${COMPOSE_PROJECT}"; then
    echo "Группа Compose ${COMPOSE_PROJECT} уже есть — подключаемся к ней."
  fi
}

check_docker() {
  echo "==> проверка Docker"

  if ! command -v docker >/dev/null 2>&1; then
    echo "Docker не найден в PATH."
    echo "Установите Docker Desktop: https://docs.docker.com/desktop/setup/install/mac-install/"
    echo "После установки откройте Docker Desktop и повторите: bash scripts/bootstrap.sh"
    exit 1
  fi

  if ! docker info >/dev/null 2>&1; then
    echo "Docker daemon не запущен."
    echo "Откройте Docker Desktop и дождитесь зелёного статуса, затем повторите:"
    echo "  bash scripts/bootstrap.sh"
    exit 1
  fi

  if ! docker compose version >/dev/null 2>&1; then
    echo "Нужен Docker Compose v2 plugin (команда: docker compose)."
    echo "Legacy docker-compose не поддерживается. Обновите Docker Desktop."
    exit 1
  fi

  echo "Docker OK ($(docker compose version --short 2>/dev/null || echo compose v2))"
}

print_summary_vars() {
  cat <<EOF

Параметры стенда:
  GP_DATABASE=${GP_DATABASE}
  GP_USER=${GP_USER}
  GP_PASSWORD=***
  GREENPLUM_DEPLOYMENT=${GREENPLUM_DEPLOYMENT}
  GREENPLUM_DATABASE_NAME=${GREENPLUM_DATABASE_NAME}
  GP_CONTAINER_NAME=${GP_CONTAINER_NAME}
  GP_SERVICE_NAME=${GP_SERVICE_NAME}
  GP_HOST_PORT=${GP_HOST_PORT}
EOF
}

# [1] args
while [[ $# -gt 0 ]]; do
  case "$1" in
    --defaults)
      USE_DEFAULTS=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Неизвестный аргумент: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

cd "${STAND_DIR}"

if [[ ! -f "${ENV_EXAMPLE}" ]]; then
  echo "Нет ${ENV_EXAMPLE} — каталог стенда повреждён."
  exit 1
fi

# [2] Docker
check_docker
note_compose_group

# [3] defaults from .env / .env.example
GP_DATABASE="$(load_default GP_DATABASE gp_dq)"
GP_USER="$(load_default GP_USER gpadmin)"
GP_PASSWORD="$(load_default GP_PASSWORD changeme)"
GREENPLUM_DEPLOYMENT="$(load_default GREENPLUM_DEPLOYMENT singlenode)"
GREENPLUM_DATABASE_NAME="$(load_default GREENPLUM_DATABASE_NAME "${GP_DATABASE}")"
GP_CONTAINER_NAME="$(load_default GP_CONTAINER_NAME "${PRIMARY_CONTAINER}")"
GP_SERVICE_NAME="$(load_default GP_SERVICE_NAME "${PRIMARY_SERVICE}")"
GP_HOST_PORT="$(load_default GP_HOST_PORT "${PRIMARY_PORT}")"
PREV_GP_DB="${GREENPLUM_DATABASE_NAME}"
PREV_GP_DEP="${GREENPLUM_DEPLOYMENT}"

# [4] dialog
if [[ "${USE_DEFAULTS}" -eq 0 ]]; then
  echo
  echo "==> параметры подключения (Enter = значение в скобках)"
  echo "    GP_* — хостовые скрипты; GREENPLUM_* — env образа woblerr."
  echo
  GP_DATABASE="$(prompt_value "GP_DATABASE" "${GP_DATABASE}")"
  GP_USER="$(prompt_value "GP_USER" "${GP_USER}")"
  GP_PASSWORD="$(prompt_password "${GP_PASSWORD}")"
  echo
  GREENPLUM_DEPLOYMENT="$(prompt_deployment "${GREENPLUM_DEPLOYMENT}")"
  warn_cluster_deployment "${GREENPLUM_DEPLOYMENT}"
  GREENPLUM_DATABASE_NAME="$(prompt_value "GREENPLUM_DATABASE_NAME (контракт образа woblerr; обычно = GP_DATABASE)" "${GP_DATABASE}")"
  resolve_stand "${GP_CONTAINER_NAME}"

  print_summary_vars

  echo
  read -r -p "Записать .env и поднять стенд? [y/N]: " confirm </dev/tty
  case "${confirm}" in
    y|Y|yes|YES) ;;
    *)
      echo "Отменено."
      exit 0
      ;;
  esac
else
  if ! is_valid_deployment "${GREENPLUM_DEPLOYMENT}"; then
    echo "GREENPLUM_DEPLOYMENT='${GREENPLUM_DEPLOYMENT}' недопустим. Допустимо: singlenode, master, segment." >&2
    echo "Исправьте .env или запустите без --defaults." >&2
    exit 1
  fi
  resolve_stand "${GP_CONTAINER_NAME}"
  echo "==> --defaults: GP_DATABASE=${GP_DATABASE} GP_USER=${GP_USER} GREENPLUM_DEPLOYMENT=${GREENPLUM_DEPLOYMENT} GREENPLUM_DATABASE_NAME=${GREENPLUM_DATABASE_NAME} GP_CONTAINER_NAME=${GP_CONTAINER_NAME} GP_SERVICE_NAME=${GP_SERVICE_NAME} GP_HOST_PORT=${GP_HOST_PORT}"
  warn_cluster_deployment "${GREENPLUM_DEPLOYMENT}"
fi

# [5] write .env (preserve GREENPLUM_IMAGE)
if [[ ! -f "${ENV_FILE}" ]]; then
  cp "${ENV_EXAMPLE}" "${ENV_FILE}"
  echo "Создан ${ENV_FILE} из .env.example"
fi
upsert_env GP_DATABASE "${GP_DATABASE}"
upsert_env GP_USER "${GP_USER}"
upsert_env GP_PASSWORD "${GP_PASSWORD}"
upsert_env GREENPLUM_DEPLOYMENT "${GREENPLUM_DEPLOYMENT}"
upsert_env GREENPLUM_DATABASE_NAME "${GREENPLUM_DATABASE_NAME}"
upsert_env GP_CONTAINER_NAME "${GP_CONTAINER_NAME}"
upsert_env GP_SERVICE_NAME "${GP_SERVICE_NAME}"
upsert_env GP_HOST_PORT "${GP_HOST_PORT}"
echo "Обновлён ${ENV_FILE}"

if [[ "${CREATE_NEW_STAND}" -eq 1 ]]; then
  write_stand_fragment "${GP_SERVICE_NAME}" "${GP_CONTAINER_NAME}" "${GP_HOST_PORT}"
fi

# [6] start + migrate + smoke
echo
echo "==> поднять один контейнер ${GP_CONTAINER_NAME} в группе ${COMPOSE_PROJECT}"
if ! up_one_stand "${GP_SERVICE_NAME}" "${GP_CONTAINER_NAME}"; then
  echo
  echo "Старт не удался. Если ошибка pull / TLS handshake timeout:"
  echo "  bash scripts/check_registry.sh"
  echo "См. Troubleshooting в README.md"
  exit 1
fi

bash "${STAND_DIR}/greenplum/scripts/wait_ready.sh"
bash "${STAND_DIR}/greenplum/scripts/configure_host_access.sh"

echo
echo "==> migrate (идемпотентно, если БД уже есть)"
bash "${STAND_DIR}/greenplum/scripts/migrate_to_gp_dq.sh" postgres "${GREENPLUM_DATABASE_NAME}"

echo
echo "==> smoke"
bash "${STAND_DIR}/greenplum/scripts/smoke.sh"

cat <<EOF

Стенд готов.

  host:      127.0.0.1
  port:      ${GP_HOST_PORT}
  database:  ${GP_DATABASE}
  user:      ${GP_USER}
  container: ${GP_CONTAINER_NAME}
  service:   ${GP_SERVICE_NAME}

  PGPASSWORD='***' psql -h 127.0.0.1 -p ${GP_HOST_PORT} -U ${GP_USER} -d ${GP_DATABASE}

IDE JDBC: greenplum/IDE-JDBC.md
Объекты deploy.sql: bash greenplum/scripts/deploy.sh (отдельный шаг)
EOF
