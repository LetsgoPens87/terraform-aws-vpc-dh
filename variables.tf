variable "vpc_name" {
  description = "VPC name"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR"
  type        = string

  validation {
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$", var.vpc_cidr))
    error_message = "Invalid CIDR format."
  }
}

variable "availability_zones" {
  description = "List of AZs"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "List of CIDRs for public subnets"
  type        = list(string)

  validation {
    condition     = alltrue([for cidr in var.public_subnet_cidrs : can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$", cidr))])
    error_message = "One or more CIDRs in public_subnet_cidrs are invalid."
  }
}

variable "private_subnet_cidrs" {
  description = "List of CIDRs for private subnets"
  type        = list(string)

  validation {
    condition     = alltrue([for cidr in var.private_subnet_cidrs : can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$", cidr))])
    error_message = "One or more CIDRs in private_subnet_cidrs are invalid."
  }
}

variable "enable_nat_gateway" {
  description = "enable or disable gateway"
  type        = bool
}

variable "single_nat_gateway" {
  description = "enable or disable one gateway for all private subnets"
  type        = bool
}

variable "enable_dns_hostnames" {
  description = "enable or disable dns hostnames"
  type        = bool
}

variable "enable_dns_support" {
  description = "enable or disable dns support"
  type        = bool
}

variable "tags" {
  description = "A map of tags to apply to resources"
  type        = map(string)
}

