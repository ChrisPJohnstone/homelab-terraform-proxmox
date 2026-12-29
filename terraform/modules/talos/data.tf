data "talos_image_factory_urls" "creation" {
  depends_on        = [talos_image_factory_schematic.this]
  count             = local.n_nodes
  talos_version     = var.talos_version_creation
  schematic_id      = talos_image_factory_schematic.this[count.index].id
  architecture      = var.architecture
  platform          = "nocloud"
  disk_image_format = "qcow2"
}

data "talos_image_factory_urls" "upgrade" {
  depends_on        = [talos_image_factory_schematic.this]
  count             = local.n_nodes
  talos_version     = var.talos_version
  schematic_id      = talos_image_factory_schematic.this[count.index].id
  architecture      = var.architecture
  platform          = "nocloud"
  disk_image_format = "qcow2"
}

data "talos_machine_configuration" "this" {
  count            = local.n_nodes
  talos_version    = var.talos_version_creation
  cluster_endpoint = local.cluster_endpoint
  cluster_name     = var.cluster_name
  machine_secrets  = talos_machine_secrets.this.machine_secrets
  machine_type     = count.index < var.n_control_planes ? "controlplane" : "worker"
  config_patches = [
    yamlencode({
      machine = {
        network = {
          interfaces = [{
            interface = var.guest_network_interface
            addresses = ["${local.node_ips[count.index]}/${var.guest_subnet_mask}"]
            routes    = [{ gateway = var.guest_gateway }]
          }]
        }
      }
    }),
    yamlencode({
      apiVersion = "v1alpha1"
      kind       = "UserVolumeConfig"
      name       = "longhorn"
      provisioning = {
        diskSelector = {
          match = "!system_disk && disk.transport == 'virtio'"
        }
        minSize = "1GiB"
        grow    = true
      }
      filesystem = {
        type = "xfs"
      }
    }),
  ]
}

data "talos_client_configuration" "this" {
  cluster_name         = var.cluster_name
  client_configuration = talos_machine_secrets.this.client_configuration
  endpoints            = [local.cluster_endpoint]
  nodes                = local.node_ips
}
