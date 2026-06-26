resource "aws_vpc" "project_vpc"{
    cidr_block = "192.168.0.0/16"
    enable_dns_hostnames = true
    enable_dns_support = true

    tags = {
        Name = "project-vpc"
    }
}

resource "aws_internet_gateway" "project_igw"{
    vpc_id = aws_vpc.project_vpc.id

    tags = {
        Name = "project-igw"
    }
}

resource "aws_subnet" "public_1a"{
    vpc_id = aws_vpc.project_vpc.id
    cidr_block = "192.168.1.0/24"
    availability_zone = "us-east-1a"
    map_public_ip_on_launch = true

    tags = {
        Name = "project-subnet-public1-us-east-1a"
    }
}

resource "aws_subnet" "private_1a"{
    vpc_id = aws_vpc.project_vpc.id
    cidr_block = "192.168.2.0/24"
    availability_zone = "us-east-1a"

    tags = {
        Name = "project-subnet-private1-us-east-1a"
    }
}

resource "aws_subnet" "public_1b"{
    vpc_id = aws_vpc.project_vpc.id
    cidr_block = "192.168.3.0/24"
    availability_zone = "us-east-1b"
    map_public_ip_on_launch = true

    tags = {
        Name = "project-subnet-public2-us-east-1b"
    }
}

resource "aws_subnet" "private_1b"{
    vpc_id = aws_vpc.project_vpc.id
    cidr_block = "192.168.4.0/24"
    availability_zone = "us-east-1b"

    tags = {
        Name = "project-subnet-private2-us-east-1b"
    }
}

resource "aws_route_table" "rtb_public"{
    vpc_id = aws_vpc.project_vpc.id

    route{
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.project_igw.id
    }

    tags = {
        Name = "project-rtb-public"
    }
}

resource "aws_route_table_association" "public_1a"{
    subnet_id = aws_subnet.public_1a.id
    route_table_id = aws_route_table.rtb_public.id
}

resource "aws_route_table_association" "public_1b"{
    subnet_id = aws_subnet.public_1b.id
    route_table_id = aws_route_table.rtb_public.id
}

resource "aws_route_table" "rtb_private_1a"{
    vpc_id = aws_vpc.project_vpc.id

    tags = {
        Name = "project-rtb-private1-us-east-1a"
    }
}

resource "aws_route_table_association" "private_1a"{
    subnet_id = aws_subnet.private_1a.id
    route_table_id = aws_route_table.rtb_private_1a.id
}

resource "aws_route_table" "rtb_private_1b"{
    vpc_id = aws_vpc.project_vpc.id

    tags = {
        Name = "project-rtb-private2-us-east-1b"
    }
}

resource "aws_route_table_association" "private_1b"{
    subnet_id = aws_subnet.private_1b.id
    route_table_id = aws_route_table.rtb_private_1b.id
}

resource "aws_vpc_endpoint" "s3"{
    vpc_id = aws_vpc.project_vpc.id
    service_name = "com.amazonaws.us-east-1.s3"
    vpc_endpoint_type = "Gateway"

    route_table_ids = [
        aws_route_table.rtb_public.id,
        aws_route_table.rtb_private_1a.id,
        aws_route_table.rtb_private_1b.id,
    ]

    tags = {
        Name = "project-vpce-s3"
    }
}