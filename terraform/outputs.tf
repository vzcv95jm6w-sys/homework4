output "subnet_cidr" {
  value = yandex_vpc_subnet.hw.v4_cidr_blocks[0]
}
output "internal_ip" {
  value = yandex_compute_instance.hw.network_interface[0].ip_address
}
output "external_ip" {
  value = yandex_compute_instance.hw.network_interface[0].nat_ip_address
}