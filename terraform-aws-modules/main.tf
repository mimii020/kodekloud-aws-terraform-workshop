resource "aws_vpc" "KK_VPC" {
    cidr_block = "10.0.0.0/16"
}

resource "aws_instance" "web" {
    instance_type = var.instance_type
    ami = var.ami
}

