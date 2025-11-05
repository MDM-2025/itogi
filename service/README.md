# Дипломный проект Skillbox - Service репозиторий

Go веб-приложение с метриками Prometheus и автоматизированным деплоем через Ansible.

## Структура проекта

service/
├── cmd/server/ # Исходный код приложения
│ ├── app.go # Основное приложение
│ └── app_test.go # Unit-тесты
├── docker/ # Docker конфигурации
│ └── Dockerfile # Docker образ приложения
├── ansible/ # Ansible для деплоя
│ ├── group_vars/
│ │ └── all.yml # Общие переменные
│ ├── inventory/
│ │ └── production.yml # Продакшен инвентарь
│ ├── playbooks/
│ │ └── deploy-service.yml # Плейбук деплоя
│ └── templates/
│ └── skillbox-app.service.j2 # Systemd unit шаблон
├── scripts/
│ └── test_in_docker.sh # Скрипт тестирования в Docker
├── docker-compose.yaml # Локальный запуск
├── run-tests.sh # Запуск тестов
├── go.mod # Go зависимости
├── go.sum # Go зависимости checksum
└── LICENSE # Лицензия проекта

## Описание приложения

Go веб-приложение с тремя эндпоинтами:

- **`/`** - Основной эндпоинт, возвращает информацию о запросе
- **`/health`** - Health check (возвращает "ok")
- **`/metrics`** - Метрики Prometheus с счётчиком запросов `skillbox_http_requests_total`

### Технологии

- **Go 1.16** - язык программирования
- **Prometheus** - метрики и мониторинг
- **Docker** - контейнеризация
- **Ansible** - автоматизация деплоя

## Быстрый старт

### Локальный запуск (без Docker)

```bash
# Установка зависимостей
go mod download

# Запуск тестов
go test -v ./...

# Сборка и запуск
GO111MODULE=on go build -o app cmd/server/app.go
./app


# Запуск тестов в Docker
./run-tests.sh

# Сборка и запуск
docker-compose build
docker-compose up

# Или напрямую
docker build -t skillbox/app -f docker/Dockerfile .
docker run -p 8080:8080 skillbox/app



# Деплой
cd ansible
ansible-playbook -i inventory/production.yml playbooks/deploy-service.yml

