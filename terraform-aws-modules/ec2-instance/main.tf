module "web_instance" {
    source = "../ec2_module"
    ami = "ami-01b799c439fd5516a"
    instance_name = "web-instance-2"
    instance_type = "t2.micro"
}