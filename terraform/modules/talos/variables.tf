variable "node_name" {
  description = "Proxmox node name"
  type        = string
  nullable    = false
}

variable "talos_version_creation" {
  description = "Version of talos linux to create cluster at"
  type        = string
  nullable    = false
}

variable "talos_version" {
  description = "Version of talos to install"
  type        = string
  nullable    = false
}

variable "architecture" {
  description = "Architecture for the talos image"
  type        = string
  nullable    = false
  default     = "amd64"
}

variable "cluster_name" {
  description = "Talos cluster name"
  type        = string
  nullable    = false
  default     = "homelab"
}

variable "n_control_planes" {
  description = "Number of kubernets control planes to create"
  type        = number
  nullable    = false
  default     = 1
}

variable "n_workers" {
  description = "Number of kubernetes workers to create"
  type        = number
  nullable    = false
  default     = 2
}

variable "guest_network_interface" {
  description = "Network interface name inside the guest"
  type        = string
  nullable    = false
}

variable "guest_subnet" {
  description = "Subnet for VM ip's"
  type        = string
  nullable    = false
}

variable "start_ip" {
  description = "Number to start last octet in kubernetes ip from"
  type        = number
  nullable    = false
}

variable "guest_subnet_mask" {
  description = "Subnet mask for guest"
  type        = number
  nullable    = false
}

variable "guest_gateway" {
  description = "Default gateway for the guest"
  type        = string
  nullable    = false
}
