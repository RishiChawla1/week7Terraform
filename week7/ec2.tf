resource "aws_instance" "public_1a" {
    ami = "ami-00e801948462f718a"
    instance_type = "t2.micro"
    key_name = "key"
    subnet_id = aws_subnet.public_1a.id
    vpc_security_group_ids = [aws_security_group.linux_ssh.id]

    tags = {
        Name = "project-ec2-public1-us-east-1a"
    }
}
resource "aws_instance" "private_1a" {
    ami = "ami-00e801948462f718a"
    instance_type = "t2.micro"
    key_name = "key"
    subnet_id = aws_subnet.private_1a.id
    vpc_security_group_ids = [aws_security_group.linux_ssh.id]

    tags = {
        Name = "project-ec2-private1-us-east-1a"
    }
}


resource "aws_instance" "public_1b" {
    ami = "ami-00e801948462f718a"
    instance_type = "t2.micro"
    key_name = "key"
    subnet_id = aws_subnet.public_1b.id
    vpc_security_group_ids = [aws_security_group.linux_ssh.id]

    tags = {
        Name = "project-ec2-public1-us-east-1b"
    }
}
resource "aws_instance" "private_1b" {
    ami = "ami-00e801948462f718a"
    instance_type = "t2.micro"
    key_name = "key"
    subnet_id = aws_subnet.private_1b.id
    vpc_security_group_ids = [aws_security_group.linux_ssh.id]

    tags = {
        Name = "project-ec2-private1-us-east-1b"
    }
}