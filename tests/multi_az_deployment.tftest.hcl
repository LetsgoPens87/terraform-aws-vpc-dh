variables {
    vpc_name             = "multi-az-vpc"
    vpc_cidr             = "10.1.0.0/16"
    availability_zones   = ["us-east-1a", "us-east-1b"]
    public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
    private_subnet_cidrs = ["10.1.3.0/24", "10.1.4.0/24"]
    enable_nat_gateway   = true
    enable_dns_support   = true
    enable_dns_hostnames = true
    tags                 = { Environment = "prod" }
}

run "multi_az_deployment" {
    command = plan

    assert {
        condition = length(module.vpc.aws_subnet.public.*.id) == 2
        error_message = "Public subnet count mismatch"
    }
    assert {
        condition = length(module.vpc.aws_subnet.private.*.id) == 2
        error_message = "Private subnet count mismatch"
    }
    assert {
        condition = sort(distinct([for subnet in module.vpc.aws_subnet.public : subnet.availability_zone])) == ["us-east-1a", "us-east-1b"]
        error_message = "Availability zones of public subnets do not match expected"
    }
}