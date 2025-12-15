variables {
    vpc_name             = "nat-disabled"
    vpc_cidr             = "10.4.0.0/16"
    availability_zones   = ["us-east-1a"]
    public_subnet_cidrs  = ["10.4.1.0/24"]
    private_subnet_cidrs = ["10.4.2.0/24"]
    enable_nat_gateway   = false
}

run "nat_gateway_disabled_test" {
    command = plan

    assert {
        condition = length(module.vpc.aws_nat_gateway.nat) == 0
        error_message = "NAT gateway was created when it should be disabled"
    }
}