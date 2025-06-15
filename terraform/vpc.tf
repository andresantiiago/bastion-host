resource "aws_vpc" "main_vpc" {
    cidr_block           = local.vars.vpc.cidr
    enable_dns_support   = true
    enable_dns_hostnames = true

    tags = merge(local.vars.tags, { Name = "main-vpc-${terraform.workspace}" })
}

resource "aws_subnet" "subnets" {
    for_each = local.vars.subnets

    vpc_id            = aws_vpc.main_vpc.id
    cidr_block        = each.value.cidr
    availability_zone = each.key

    tags = merge(local.vars.tags, { Name = format("subnet-%s", each.key) })

    depends_on = [ aws_vpc.main_vpc ]
}