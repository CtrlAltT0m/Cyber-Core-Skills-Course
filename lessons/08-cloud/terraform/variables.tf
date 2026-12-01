variable "region" {
  description = "AWS region to build the lab in"
  type        = string
  default     = "eu-west-2" # London
}

variable "project" {
  description = "Name prefix used for every resource"
  type        = string
  default     = "ccsc-ad-lab"
}

variable "vpc_cidr" {
  description = "CIDR block for the lab VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block for the lab subnet (must sit inside vpc_cidr)"
  type        = string
  default     = "10.10.1.0/24"
}

variable "admin_cidr" {
  description = "Your public IP in CIDR form (e.g. 203.0.113.10/32). Only this address can reach RDP and WinRM."
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0)) && var.admin_cidr != "0.0.0.0/0"
    error_message = "admin_cidr must be a valid CIDR and must not be 0.0.0.0/0."
  }
}

variable "admin_password" {
  description = "Local Administrator password set on every Windows host (becomes the domain admin password on the DC). Pass it with TF_VAR_admin_password, never in a file."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.admin_password) >= 14
    error_message = "Use at least 14 characters."
  }
}

variable "client_count" {
  description = "How many domain-joined client servers to build"
  type        = number
  default     = 2
}

variable "dc_instance_type" {
  description = "Instance size for the Domain Controller"
  type        = string
  default     = "t3.medium"
}

variable "client_instance_type" {
  description = "Instance size for the clients"
  type        = string
  default     = "t3.medium"
}
