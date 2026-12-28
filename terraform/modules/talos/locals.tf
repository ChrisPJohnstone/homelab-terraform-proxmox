locals {
  cluster_endpoint = "https://${var.guest_subnet}.${var.start_ip}:6443"
  n_nodes          = var.n_control_planes + var.n_workers
  node_ips = [
    for n in range(local.n_nodes) :
    "${var.guest_subnet}.${var.start_ip + n}"
  ]
}
