variable "proxmox_api_url" {
  default = "https://pve.sijabright.my.id/api2/json"
}

variable "proxmox_user" {}

variable "proxmox_password" {}

variable "ct_count" {
  default = 36
}

variable "vm_id_start" {
  default = 400
}

variable "template_name" {
  default = "ubuntu-24.04-standard_24.04-2_amd64.tar.zst"
}

variable "node_name" {
  default = "pve"
}

variable "storage" {
  default = "local-lvm"
}