variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
}

variable "location" {
  type        = string
  description = "Azure region for all resources"
}

variable "vnet_name" {
  type        = string
  description = "Name of the Virtual Network"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Address space for the Virtual Network"
}

variable "subnet_name" {
  type        = string
  description = "Name of the Subnet"
}

variable "subnet_address_prefixes" {
  type        = list(string)
  description = "Address prefixes for the Subnet"
}

variable "public_ip_name" {
  type        = string
  description = "Name of the Public IP"
}

variable "nsg_name" {
  type        = string
  description = "Name of the Network Security Group"
}

variable "allowed_ssh_cidr" {
  type        = string
  description = "Source IP/CIDR allowed for SSH (port 22)"
}

variable "nic_name" {
  type        = string
  description = "Name of the Network Interface"
}

variable "vm_name" {
  type        = string
  description = "Name of the Linux Virtual Machine"
}

variable "vm_size" {
  type        = string
  description = "Size of the Virtual Machine"
}

variable "availability_zone" {
  type        = string
  description = "Optional Azure Availability Zone for Public IP and VM (e.g. \"2\" or \"3\")"
  default     = null
}

variable "admin_username" {
  type        = string
  description = "Admin username for the VM"
}

variable "use_generated_ssh_key" {
  type        = bool
  description = "Generate an SSH key pair with Terraform (true) or use ssh_public_key_path (false)"
  default     = true
}

variable "ssh_public_key_path" {
  type        = string
  description = "Path to an existing SSH public key file (used when use_generated_ssh_key is false)"
  default     = "~/.ssh/id_rsa.pub"
}
