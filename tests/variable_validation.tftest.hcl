variables {
  vpc_name             = "test-vpc"
  vpc_cidr             = "10.0.0.0/33"  # invalid CIDR
  availability_zones = ["us-east-1a"]
  public_subnet_cidrs  = ["10.5.1.0/24"]
  private_subnet_cidrs = ["10.5.2.0/24"]
  enable_nat_gateway   = false
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = { Environment = "test" }
}

run "vpc_invalid_cidr_test" {
  command = plan

  # Assert that the plan fails due to invalid CIDR
  assert {
    condition = false
    error_message = "Expected plan to fail due to invalid CIDR, but it succeeded."
  }
}