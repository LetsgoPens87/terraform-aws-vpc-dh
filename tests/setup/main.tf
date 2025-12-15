terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

provider "null" {}

# Mock VPC resource
resource "null_resource" "vpc" {
  triggers = {
    vpc_id = "mock-vpc-id"
  }
}

# Mock subnets
resource "null_resource" "public_subnet" {
  count = length(var.public_subnet_cidrs)
  triggers = {
    subnet_id = "mock-public-${count.index}"
  }
}

resource "null_resource" "private_subnet" {
  count = length(var.private_subnet_cidrs)
  triggers = {
    subnet_id = "mock-private-${count.index}"
  }
}

# Mock route tables
resource "null_resource" "public_rt" {
  triggers = {
    route_table_id = "mock-public-rt"
  }
}

resource "null_resource" "private_rt" {
  triggers = {
    route_table_id = "mock-private-rt"
  }
}

# Outputs to match your test assertions
output "vpc_id" {
  value = null_resource.vpc.triggers.vpc_id
}

output "public_subnet_ids" {
  value = [for i in range(length(var.public_subnet_cidrs)) => "mock-public-${i}"]
}

output "private_subnet_ids" {
  value = [for i in range(length(var.private_subnet_cidrs)) => "mock-private-${i}"]
}