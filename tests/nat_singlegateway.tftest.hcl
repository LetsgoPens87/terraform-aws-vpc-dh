variables {
    vpc_name             = "nat-single"
    vpc_cidr             = "10.2.0.0/16"
    availability_zones   = ["us-east-1a"]
    public_subnet_cidrs  = ["10.2.1.0/24"]
    private_subnet_cidrs = ["10.2.2.0/24"]
    enable_nat_gateway   = true
    single_nat_gateway   = true
    enable_dns_support   = true
    enable_dns_hostnames = true
    tags                 = {}
}

run "nat_single_gateway" {
    command = plan

    assert {
        condition = length(module.vpc.aws_nat_gateway.nat) == 1
        error_message = "Expected exactly 1 NAT Gateway, but found a different number."
    }
}