variable "name" {
  type        = string
  description = "Name of the virtual machine"
}

variable "title" {
  type = string
}

variable "description" {
  type        = string
  default     = null
  description = "Description of the virtual machine"
}

variable "network_bridge" {
  type        = string
  description = "The name of the network bridge to use"
}

variable "autostart" {
  type        = bool
  default     = true
  description = "Whether the virtual machine should start automatically"
}

variable "running" {
  type        = bool
  default     = true
  description = "Whether the virtual machine should be running"
}

variable "features_acpi" {
  type        = bool
  default     = true
  description = "Whether the virtual machine should have ACPI enabled"
}

variable "features_apic" {
  default = {}
}

variable "memory" {
  type        = number
  default     = 2048
  description = "The amount of memory to allocate to the virtual machine in the specified unit"
}

variable "memory_unit" {
  type        = string
  default     = "MiB"
  description = "The unit of measurement for the virtual machine's memory"
}

variable "vcpu" {
  type        = number
  default     = 1
  description = "The number of virtual CPUs to allocate to the virtual machine"
}

variable "root_volume_pool" {
  type        = string
  default     = "default"
  description = "The name of the libvirt storage pool to use for the root volume"
}

variable "root_volume_capacity" {
  type        = number
  description = "The capacity of the root volume in the specified unit"
  default     = 20
}

variable "root_volume_capacity_unit" {
  type        = string
  default     = "GiB"
  description = "The unit of measurement for the root volume capacity"
}

variable "root_volume_backing_store_path" {
  type        = string
  description = "The path to the backing store for the root volume"
}

variable "additional_volumes" {
  type = list(object({
    name          = string
    pool          = optional(string)
    capacity      = number
    capacity_unit = string
  }))
  default = []
}

variable "cloudinit_user_data" {
  type        = string
  description = "The user data for the cloud-init configuration"
}

variable "cloudinit_meta_data" {
  type        = string
  default     = null
  description = "The meta data for the cloud-init configuration"
}

variable "cloudinit_network_config" {
  type        = string
  default     = null
  description = "The network configuration for the cloud-init configuration"
}

variable "cloudinit_pool" {
  type        = string
  default     = "default"
  description = "The name of the libvirt storage pool to use for the cloud-init volume"
}
