terraform {
  required_version = ">= 1.13.11, < 2.0.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.126"
    }
  }
}

provider "proxmox" {
  endpoint  = "https://${var.host}:${var.port}"
  insecure  = var.insecure
  api_token = local.api_token
  ssh {
    agent    = true
    username = var.ssh_username
  }
}
