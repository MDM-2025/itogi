terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.168.0"
    }
  }
}

provider "yandex" {
  service_account_key_file = "sa-key.json"
  cloud_id                 = "b1gj4kav5am4ra3ukgl3"
  folder_id                = "b1g5gbjgup1rht2m1ngb"
  zone                     = "ru-central1-a"
}