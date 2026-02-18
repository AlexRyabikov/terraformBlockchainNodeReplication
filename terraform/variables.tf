variable "hcloud_token" {
  type        = string
  sensitive   = true
  description = "Hetzner Cloud API token."
}

variable "cluster_name" {
  type        = string
  default     = "node-fleet"
  description = "Prefix used for VM names."
}

variable "node_count" {
  type        = number
  default     = 3
  description = "How many VMs/nodes to create."
}

variable "server_type" {
  type        = string
  default     = "cpx21"
  description = "Hetzner server type."
}

variable "image" {
  type        = string
  default     = "ubuntu-22.04"
  description = "OS image."
}

variable "location" {
  type        = string
  default     = "fsn1"
  description = "Hetzner location."
}

variable "ssh_key_ids" {
  type        = list(number)
  description = "Existing Hetzner SSH key IDs to inject into VMs."
}

variable "ansible_user" {
  type        = string
  default     = "root"
  description = "SSH user for Ansible inventory."
}

variable "inventory_path" {
  type        = string
  default     = "../ansible/inventory.ini"
  description = "Where to write generated Ansible inventory."
}
