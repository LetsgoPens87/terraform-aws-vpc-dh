variables {
    vpc_name             = "tag-test"
    vpc_cidr             = "10.6.0.0/16"
    availability_zones   = ["us-east-1a"]
    public_subnet_cidrs  = ["10.6.1.0/24"]
    private_subnet_cidrs = ["10.6.2.0/24"]
    enable_nat_gateway   = false
    tags                 = {
      Project = "MyProject"
    }
}

run "tag_propagation" {
    command = plan

    assert {
        condition = module.vpc.aws_vpc.vpc.tags.Project == "MyProject"
        error_message = "VPC tags Project does not match expected"
    }
    assert {
        condition = alltrue([for subnet in module.vpc.aws_subnet.public : subnet.tags.Project == "MyProject"])
        error_message = "Public subnet tags Project do not match expected"
    }
    assert {
        condition = alltrue([for subnet in module.vpc.aws_subnet.private : subnet.tags.Project == "MyProject"])
        error_message = "Private subnet tags Project do not match expected"
    }
}