# Используем существующую сеть default
data "yandex_vpc_network" "default" {
  name = "default"
}

data "yandex_vpc_subnet" "default" {
  name = "default-ru-central1-a"
}


resource "yandex_vpc_security_group" "app_sg" {
  name        = "app-security-group"
  description = "Security group for web application"
  network_id  = data.yandex_vpc_network.default.id

  ingress {
    protocol       = "TCP"
    description    = "HTTP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 80
  }

  ingress {
    protocol       = "TCP"
    description    = "HTTPS"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 443
  }

  ingress {
    protocol       = "TCP"
    description    = "SSH"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 22
  }

  # ПРАВИЛО - для health checks балансировщика
  ingress {
    protocol       = "TCP"
    description    = "Application health checks"
    v4_cidr_blocks = ["0.0.0.0/0"]  # или "192.168.10.0/24" для большей безопасности
    port           = 8080
  }

  egress {
    protocol       = "ANY"
    description    = "Outbound traffic"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 0
    to_port        = 65535
  }
}