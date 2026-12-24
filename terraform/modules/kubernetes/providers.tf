terraform {
  required_version = ">= 1.13.11, < 2.0.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.126"
    }
    null = {
      source  = "hashicorp/null"
      version = ">= 3.3.1, < 4.0.0"
    }
  }
}
