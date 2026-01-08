terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "3.0.2-rc03"
    }
  }
}

provider "proxmox" {
  pm_api_url  = var.proxmox_api_url
  pm_user     = var.proxmox_user
  pm_password = var.proxmox_password
}

resource "proxmox_lxc" "ubuntu_cts" {
  count       = var.ct_count
  vmid        = var.vm_id_start + count.index
  hostname        = "CT-${21177 + count.index}"
  target_node = var.node_name
  ostemplate  = "local:vztmpl/${var.template_name}"
  cores       = 1
  memory      = 1024
  swap        = 0
  password    = "ct${21177 + count.index}"

  network {
    name   = "eth0"
    bridge = "vmbr0"
    ip     = "10.20.11.${90 + count.index}/24"
    gw     = "10.20.11.1"
  }

  rootfs {
    storage = var.storage
    size    = "32G"
  }

  features {
    nesting = true
  }

  unprivileged = true
  start        = true
}
