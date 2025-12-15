vpc_name             = "my-vpc"
vpc_cidr             = "10.0.0.0/16"
availability_zones   = ["us-west-1a", "us-west-1c"]
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
tags = {
  Environment = "Production"
  Project     = "MyApp"
}
enable_nat_gateway   = true
single_nat_gateway   = true
enable_dns_support   = true
enable_dns_hostnames = true