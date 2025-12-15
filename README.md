# VPC Terraform Module

This Terraform module creates a Virtual Private Cloud (VPC) with public and private subnets, NAT gateways, route tables, and an internet gateway.

## Usage

```hcl
module "vpc" {
  source = "./path-to-your-module"

  vpc_name              = "my-vpc"
  vpc_cidr              = "10.0.0.0/16"
  availability_zones    = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs  = ["10.0.3.0/24", "10.0.4.0/24"]
  enable_nat_gateway    = true
  single_nat_gateway    = false
  enable_dns_hostnames  = true
  enable_dns_support    = true
  tags                  = {
    Environment = "dev"
  }
}