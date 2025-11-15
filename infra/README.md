# проект Skillbox - Infra репозиторий

# Инфраструктура для развертывания веб-приложения в Yandex Cloud

## Структура проекта

infra/
├── terraform/ # Terraform манифесты для инфраструктуры
│ ├── main.tf # Конфигурация провайдера Yandex Cloud
│ ├── compute.tf # ВМ приложения
│ ├── network.tf # Сеть и группы безопасности
│ ├── loadbalancer.tf # Балансировщик нагрузки
│ └── outputs.tf # Output переменные
├── ansible/
│ ├── inventory/
│ │ └── production.yaml # Инвентарь для продакшена
│ └── playbooks/
│ └── setup-docker.yaml # Ansible плейбук для установки Docker
└── README.md







## Инфраструктура

### Terraform манифесты создают:

1. **Виртуальная машина** (`compute.tf`):
   - Ubuntu 22.04
   - 2 vCPU, 2 GB RAM
   - Публичный IP адрес
   - SSH доступ

2. **Сетевая инфраструктура** (`network.tf`):
   - Группа безопасности с правилами для:
     - HTTP (80)
     - HTTPS (443) 
     - SSH (22)
     - Health checks приложения (8080)

3. **Балансировщик нагрузки** (`loadbalancer.tf`):
   - Сетевой балансировщик нагрузки
   - HTTP listener на порту 80
   - Health checks на порту 8080
   - Направление трафика на ВМ приложения

### Ansible плейбуки:

- **setup-docker.yaml** - установка Docker и Docker Compose на серверах приложения



### Развертывание инфраструктуры

```bash
cd terraform

# Инициализация Terraform
terraform init

# Просмотр плана развертывания
terraform plan

# Применение конфигурации
terraform apply


### Настройка Docker на серверах
cd ansible

# Запуск плейбука для установки Docker
ansible-playbook -i inventory/production.yaml playbooks/setup-docker.yaml

Outputs после развертывания
После применения Terraform будут выведены:

IP адрес виртуальной машины

IP адрес балансировщика нагрузки

Информация о домене для DNS настройки