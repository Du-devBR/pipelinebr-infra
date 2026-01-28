output "nodes" {
  description = "Nós do cluster com nome e IP"
  value = [
    for i in range(var.vm_count) : {
      name = proxmox_vm_qemu.k8s_cluster[i].name
      ip   = cidrhost(var.cidr_base, var.ipconfig0 + i)
    }
  ]
}
