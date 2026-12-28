module "debian_image" {
  source       = "./modules/files/"
  node_name    = var.node_name
  content_type = "import"
  file_name    = "debian-13.qcow2"
  source_file  = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
}

module "database" {
  depends_on              = [module.debian_image]
  source                  = "./modules/database/"
  node_name               = var.node_name
  debian_image_id         = module.debian_image.id
  guest_username          = var.guest_username
  ssh_public_key_file     = var.ssh_public_key_file
  guest_ip                = "${var.guest_subnet}.${var.database_ip}"
  guest_network_interface = var.guest_network_interface
  guest_subnet_mask       = var.guest_subnet_mask
  guest_gateway           = "${var.guest_subnet}.${var.guest_gateway}"
  guest_dns_servers       = var.guest_dns_servers
  postgresql_version      = var.postgresql_version
  admin_password          = var.postgres_admin_password
}

module "talos" {
  source                  = "./modules/talos/"
  node_name               = var.node_name
  guest_network_interface = var.guest_network_interface
  guest_subnet            = var.guest_subnet
  start_ip                = var.kubernetes_start_ip
  guest_subnet_mask       = var.guest_subnet_mask
  guest_gateway           = "${var.guest_subnet}.${var.guest_gateway}"
  talos_version_creation  = var.talos_version_creation
  talos_version           = var.talos_version
}
