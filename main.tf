locals {
  ssh_public_key = file("~/.ssh/id_ed25519.pub")
}

module "k8s_cluster" {
  source   = "./modules/proxmox_cluster_k8s"
  for_each = var.node_configurations

  customer_name  = var.customer_name
  name_project   = var.name_project
  env            = var.env
  name           = each.value.name
  vm_count       = each.value.vm_count
  vm_cpu_cores   = each.value.vm_cpu_cores
  vm_memory_mb   = each.value.vm_memory_mb
  vm_disk_gb     = each.value.vm_disk_gb
  vm_agent       = each.value.vm_agent
  vmid           = each.value.vmid
  target_node    = each.value.target_node
  template_name  = each.value.template_name
  storage        = each.value.storage
  ssh_public_key = local.ssh_public_key
  ciuser         = each.value.ciuser
  network        = each.value.network
  ipconfig0      = each.value.ipconfig0
  cidr_base      = var.cidr_base
  cidr_gateway   = var.cidr_gateway
  tags           = var.tags
}
