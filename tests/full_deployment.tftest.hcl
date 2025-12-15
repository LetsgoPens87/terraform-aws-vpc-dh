variables {
    vpc_name             = "integration-full"
    vpc_cidr             = "10.10.0.0/16"
    availability_zones   = ["us-east-1a", "us-east-1b"]
    public_subnet_cidrs  = ["10.10.1.0/24", "10.10.2.0/24"]
    private_subnet_cidrs = ["10.10.3.0/24", "10.10.4.0/24"]
    enable_nat_gateway   = true
    enable_dns_support   = true
    enable_dns_hostnames = true
    tags                 = { Environment = "integration" }
}

run "full_deployment_test" {
    command = plan

    assert {
        condition = module.vpc.aws_vpc.vpc.cidr_block == "10.10.0.0/16"
        error_message = "VPC CIDR block does not match expected"
    }
    assert {
        condition = length(module.vpc.aws_subnet.public.*.id) == 2
        error_message = "Public subnets count mismatch"
    }
    assert {
        condition = length(module.vpc.aws_subnet.private.*.id) == 2
        error_message = "Private subnets count mismatch"
    }
    assert {
        condition = contains(
            module.vpc.aws_route_table.public.route,
            {
                destination_cidr_block = "0.0.0.0/0"
                gateway_id             = "aws_internet_gateway.igw.id"
            }
        )
        error_message = "Route table does not contain the expected route"
    }
}