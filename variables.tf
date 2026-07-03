variable "nutanix_endpoint" {
  description = "Prism Central endpoint (IP or FQDN)."
  type        = string
}

variable "nutanix_port" {
  description = "Prism Central API port."
  type        = number
  default     = 9440
}

variable "nutanix_insecure" {
  description = "Set to true only when using self-signed certificates."
  type        = bool
  default     = true
}

variable "nutanix_wait_timeout" {
  description = "Provider-wide operation timeout in minutes."
  type        = number
  default     = 20
}

variable "nutanix_username" {
  description = "Prism Central username. Optional when using API key."
  type        = string
  default     = null
  sensitive   = true
}

variable "nutanix_password" {
  description = "Prism Central password. Optional when using API key."
  type        = string
  default     = null
  sensitive   = true
}

variable "nutanix_api_key" {
  description = "Prism Central API key. Optional alternative to username/password."
  type        = string
  default     = null
  sensitive   = true
}

variable "cluster_name" {
  description = "Target AHV cluster name where the VM will be created."
  type        = string
}

variable "subnet_name" {
  description = "Target subnet name for the VM NIC."
  type        = string
}

variable "image_name" {
  description = "Optional existing image name used for the OS disk. Leave blank for a bare VM dry-run."
  type        = string
  default     = null
}

variable "vm_name" {
  description = "Name of the virtual machine."
  type        = string
}

variable "vm_description" {
  description = "Description for the virtual machine."
  type        = string
  default     = "Managed by Terraform"
}

variable "vm_num_sockets" {
  description = "Number of CPU sockets."
  type        = number
  default     = 1
}

variable "vm_num_cores_per_socket" {
  description = "Number of CPU cores per socket."
  type        = number
  default     = 1
}

variable "vm_memory_size_gib" {
  description = "Memory size in GiB."
  type        = number
  default     = 4
}

variable "vm_disk_size_gib" {
  description = "Boot disk size in GiB."
  type        = number
  default     = 50
}

variable "vm_power_state" {
  description = "Initial VM power state."
  type        = string
  default     = "ON"

  validation {
    condition     = contains(["ON", "OFF"], var.vm_power_state)
    error_message = "vm_power_state must be either ON or OFF."
  }
}
