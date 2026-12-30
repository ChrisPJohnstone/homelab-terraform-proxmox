resource "talos_image_factory_schematic" "this" {
  count = local.n_nodes
  schematic = yamlencode({
    customization = {
      embeddedMachineConfiguration = yamlencode({
        apiVersion = "v1alpha1"
        kind       = "LinkConfig"
        name       = var.guest_network_interface
        addresses = [{
          address = "${local.node_ips[count.index]}/${var.guest_subnet_mask}"
        }]
        routes = [{ gateway = var.guest_gateway }]
      })
      systemExtensions = {
        officialExtensions = [
          "siderolabs/iscsi-tools",
          "siderolabs/qemu-guest-agent",
          "siderolabs/util-linux-tools",
        ]
      }
    }
  })
}

module "talos_image" {
  depends_on   = [data.talos_image_factory_urls.creation]
  source       = "../files/"
  count        = local.n_nodes
  node_name    = var.node_name
  content_type = "import"
  file_name    = "talos-${count.index}.qcow2"
  source_file  = data.talos_image_factory_urls.creation[count.index].urls.disk_image
}

module "nodes" {
  depends_on            = [module.talos_image]
  source                = "../vm"
  count                 = local.n_nodes
  node_name             = var.node_name
  vm_name               = "talos-${count.index}"
  image_id              = module.talos_image[count.index].id
  disk_size             = 100
  additional_disk_sizes = [50]
}

resource "talos_machine_secrets" "this" {
  talos_version = var.talos_version_creation
}

resource "talos_machine" "this" {
  depends_on = [
    data.talos_image_factory_urls.upgrade,
    module.nodes,
    talos_machine_secrets.this,
  ]
  count                 = local.n_nodes
  node                  = local.node_ips[count.index]
  client_configuration  = talos_machine_secrets.this.client_configuration
  machine_configuration = data.talos_machine_configuration.this[count.index].machine_configuration
  image                 = data.talos_image_factory_urls.upgrade[count.index].urls.installer
  kubeconfig_wo         = ephemeral.talos_cluster_kubeconfig.this.kubeconfig_raw
}

resource "talos_machine_bootstrap" "this" {
  depends_on           = [talos_machine.this]
  client_configuration = talos_machine_secrets.this.client_configuration
  node                 = local.node_ips[0]
}

resource "talos_cluster_kubeconfig" "this" {
  depends_on           = [talos_machine_bootstrap.this]
  client_configuration = talos_machine_secrets.this.client_configuration
  node                 = local.node_ips[0]
}
