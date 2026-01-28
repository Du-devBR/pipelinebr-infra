variable "customer_name" {
  description = "Nome do cliente"
  type        = string

}

variable "name_project" {
  description = "Nome do projeto"
  type        = string
}

variable "env" {
  description = "Ambiente que será provisionado"
  type        = string
}

variable "proxmox_api_url" {
  description = "URL da API do Proxmox"
  type        = string
}

variable "cidr_base" {
  description = "Base do CIDR para a rede"
  type        = string

}
variable "cidr_gateway" {
  description = "Gateway da rede"
  type        = string
}


variable "node_configurations" {
  description = "Configurações das máquinas virtuais por tipo de nó"
  type = map(object({
    vm_count      = number
    vm_cpu_cores  = number
    vm_memory_mb  = number
    vm_disk_gb    = number
    vm_agent      = number
    vmid          = number
    name          = string
    target_node   = string
    template_name = string
    storage       = string
    ciuser        = string
    network       = map(any)
    ipconfig0     = number
  }))
}

variable "tags" {
  description = "Tags para os recursos"
  type        = map(any)
}
