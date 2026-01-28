
##### DADOS GERAIS DO PROJETO #####

customer_name = "your_customer"
name_project  = "k8s"
env           = "dev"
cidr_base     = "192.168.0.0/24"
cidr_gateway  = "192.168.0.1"
tags = {
  owner       = "you@example.com"
  environment = "dev"
  project     = "pipelinebr-k8s"
}

# URL da API do Proxmox - usar variáveis de ambiente para credenciais/tokens
proxmox_api_url = "https://PROXMOX_HOST:8006/api2/json"

##### CONFIGURAÇÕES DAS MÁQUINAS VIRTUAIS (exemplo) #####
# Ajuste `vm_count`, `vmid`, `ipconfig0` e demais valores conforme necessário
node_configurations = {
  master = {
    vm_count      = 1
    vm_cpu_cores  = 2
    vm_memory_mb  = 4096
    vm_disk_gb    = 20
    vm_agent      = 1
    vmid          = 100
    name          = "master"
    target_node   = "PROXMOX_NODE"
    template_name = "ubuntu-cloud-template"
    storage       = "local-lvm"
    ciuser        = "ubuntu"
    network = {
      id     = 0
      model  = "virtio"
      bridge = "vmbr0"
    }
    ipconfig0 = 21
  }
  worker = {
    vm_count      = 2
    vm_cpu_cores  = 2
    vm_memory_mb  = 4096
    vm_disk_gb    = 20
    vm_agent      = 1
    vmid          = 200
    name          = "worker"
    target_node   = "PROXMOX_NODE"
    template_name = "ubuntu-cloud-template"
    storage       = "local-lvm"
    ciuser        = "ubuntu"
    network = {
      id     = 0
      model  = "virtio"
      bridge = "vmbr0"
    }
    ipconfig0 = 31
  }
}

# Observações:
# - Nunca commite credenciais (tokens/senhas). Use variáveis de ambiente
#   ou mecanismos de secret manager e referencie-as no Terraform.
# - Renomeie este arquivo para `terraform.tfvars` localmente antes de usar.
