variables {
    vpc_name             = "test-vpc"
    vpc_cidr             = "10.0.0.0/16"
    availability_zones   = ["us-east-1a"]
    public_subnet_cidrs  = ["10.0.1.0/24"]
    private_subnet_cidrs = ["10.0.2.0/24"]
    enable_nat_gateway   = false
    enable_dns_support   = true
    enable_dns_hostnames = true
    tags                 = { Environment = "test" }
}

run "vpc_minimal_setup" {
    command = plan

    assert {
        condition = module.vpc.aws_vpc.vpc.cidr_block == "10.0.0.0/16"
        error_message = "VPC CIDR block does not match expected"
    }
    assert {
        condition = module.vpc.aws_vpc.vpc.enable_dns_support == true
        error_message = "enable_dns_support is not true"
    }
    assert {
        condition = module.vpc.aws_vpc.vpc.enable_dns_hostnames == true
        error_message = "enable_dns_hostnames is not true"
    }
    assert {
        condition = length(module.vpc.aws_subnet.public.*.id) == 1
        error_message = "Public subnet count mismatch"
    }
    assert {
        condition = length(module.vpc.aws_subnet.private.*.id) == 1
        error_message = "Private subnet count mismatch"
    }
}