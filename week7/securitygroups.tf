resource "aws_security_group" "linux_ssh" {
    name = "linux_ssh"
    description = "inbound and outbound rules to allow ssh in from anywhere"

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "allow ssh inbound"
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}