output "app_server_external_ip" {
  value = yandex_compute_instance.app_server.network_interface[0].nat_ip_address
}

output "load_balancer_ip" {
  value = one([for listener in yandex_lb_network_load_balancer.app_balancer.listener : 
    one(listener.external_address_spec).address
  ])
}

output "domain_info" {
  value = {
    primary_domain = "ft-1.ru"
    www_domain     = "www.ft-1.ru"
    load_balancer  = one([for listener in yandex_lb_network_load_balancer.app_balancer.listener : 
      one(listener.external_address_spec).address
    ])
  }
}

output "load_balancer_ip_for_dns" {
  description = "IP адрес балансировщика для настройки DNS в рег.ру"
  value = one([for listener in yandex_lb_network_load_balancer.app_balancer.listener : 
    one(listener.external_address_spec).address
  ])
}