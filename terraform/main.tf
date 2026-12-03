terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}
provider "yandex" {
  zone = var.zone
}
data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts"
}
resource "yandex_vpc_network" "hw" {
  name = "hw-network"
}
resource "yandex_vpc_subnet" "hw" {
  name           = "hw-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.hw.id
  v4_cidr_blocks = ["10.0.1.0/24"]
}
resource "yandex_vpc_security_group" "hw" {
  name       = "hw-sg"
  network_id = yandex_vpc_network.hw.id
  ingress {
    description    = "SSH"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description    = "All outgoing"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "yandex_compute_instance" "hw" {
  name        = "hw-vm"
  hostname    = "hw-vm"
  platform_id = "standard-v3"
  zone        = var.zone
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }
  scheduling_policy {
    preemptible = true
  }
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = "network-hdd"
      size     = 10
    }
  }
  network_interface {
    subnet_id          = yandex_vpc_subnet.hw.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.hw.id]
  }
  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yaml", {
      username = var.vm_user
      ssh_key  = trimspace(file(pathexpand(var.ssh_public_key_path)))
    })
  }
}