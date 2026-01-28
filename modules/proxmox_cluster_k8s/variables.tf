variable "customer_name" {
  type = string
}

variable "name_project" {
  type = string
}

variable "env" {
  type = string
}

variable "name" {
  type = string
}

variable "vm_count" {
  type = number
}

variable "vm_cpu_cores" {
  type = number
}

variable "vm_memory_mb" {
  type = number
}

variable "vm_disk_gb" {
  type = number
}

variable "vm_agent" {
  type = number
}

variable "vmid" {
  type = number
}

variable "target_node" {
  type = string
}

variable "template_name" {
  type = string
}

variable "storage" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

variable "ciuser" {
  type = string
}

variable "network" {
  type = map(any)
}

variable "ipconfig0" {
  type = string
}

variable "cidr_base" {
  description = "Base do CIDR para a rede"
  type        = string

}
variable "cidr_gateway" {
  description = "Gateway da rede"
  type        = string
}

variable "tags" {
  type = map(any)
}
