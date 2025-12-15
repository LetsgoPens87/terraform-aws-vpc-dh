variables {
    vpc_name             = "integration-net"
    vpc_cidr             = "10.20.0.0/16"
    availability_zones   = ["us-east-1a"]
    public_subnet_cidrs  = ["10.20.1.0/24"]
    private_subnet_cidrs = ["10.20.2.0/24"]
    enable_nat_gateway   = true
}

run "network_connectivity" {
    command = plan

    assert {
        condition = contains(
            module.vpc.aws_route_table.public.route,
            {
                destination_cidr_block = "0.0.0.0/0"
                gateway_id             = "aws_internet_gateway.igw.id"
            }
        )
        error_message = "Public route table does not contain route to IGW"
    }

    assert {
        condition = contains(
            module.vpc.aws_route.private.route,
            {
                destination_cidr_block = "0.0.0.0/0"
                nat_gateway_id         = "aws_nat_gateway.nat.id"
            }
        )
        error_message = "Private route table does not contain route to NAT Gateway"
    }

    # Note: You need to replace "subnet-xyz" with actual subnet IDs after deployment
    assert {
        condition = contains(
            module.vpc.aws_route_table_association.private.*.subnet_id,
            "subnet-xyz"  # replace with actual subnet IDs
        )
        error_message = "Private subnet route table association missing expected subnet ID"
    }
}