# --- Node ---
resource "proxmox_vm_qemu" "k8s_cluster" {
  count       = var.vm_count
  name        = "${var.customer_name}-${var.name_project}-${var.env}-${var.name}-${count.index + 1}"
  target_node = var.target_node
  vmid        = "${var.vmid}${count.index + 1}"
  clone       = var.template_name

  # Configurações Básicas
  agent  = var.vm_agent
  cores  = var.vm_cpu_cores
  memory = var.vm_memory_mb
  boot   = "order=scsi0"
  scsihw = "virtio-scsi-single"

  # Configuração de Serial (Obrigatório para ver logs do Cloud-Init no Proxmox)
  serial {
    id = 0
  }

  # --- NOVO BLOCO DE DISCOS (Sintaxe v3) ---
  disks {
    scsi {
      scsi0 {
        disk {
          storage = var.storage
          size    = "${var.vm_disk_gb}G"
          # O "type" é inferido pelo bloco (scsi), não precisa declarar dentro
        }
      }
    }
    ide {
      ide2 { # Geralmente o drive de CloudInit fica no IDE2
        cloudinit {
          storage = var.storage
        }
      }
    }
  }

  # --- NOVO BLOCO DE REDE (Sintaxe v3) ---
  network {
    id     = var.network.id
    model  = var.network.model
    bridge = var.network.bridge
  }

  # --- Cloud-Init ---
  ciuser    = var.ciuser
  sshkeys   = var.ssh_public_key
  ipconfig0 = "ip=${cidrhost(var.cidr_base, var.ipconfig0 + count.index)}/24,gw=${var.cidr_gateway}"
  tags = join(",", [
    for k, v in var.tags :
    "${k}-${replace(v, ".", "_")}"
  ])

}
