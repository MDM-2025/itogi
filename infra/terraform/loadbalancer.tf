resource "yandex_lb_network_load_balancer" "app_balancer" {
  name = "app-balancer"

  listener {
    name = "http-listener"
    port = 80
    external_address_spec {
      ip_version = "ipv4"
    }
    target_port = 8080 # добавлен из-за недоступности приложения
  }

  attached_target_group {
    target_group_id = yandex_lb_target_group.app_target_group.id

    healthcheck {
      name = "tcp"
      tcp_options {
        port = 8080  # TCP проверка порта 8080
      }
    }
  }
}

resource "yandex_lb_target_group" "app_target_group" {
  name      = "app-target-group"
  region_id = "ru-central1"

  target {
    subnet_id = data.yandex_vpc_subnet.default.id
    address   = yandex_compute_instance.app_server.network_interface.0.ip_address  # Использовать внутренний IP app_server
  }
}