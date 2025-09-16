data "aws_instance" "CLI-Instance" {
    instance_id = "i-0197d8da8b9cc2786"
}

output "nontf_instance_ip" {
    value = data.aws_instance.CLI-Instance.public_ip
}