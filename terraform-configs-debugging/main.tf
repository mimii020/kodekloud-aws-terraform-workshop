resource "aws_instance" "ec2-instance" {
  ami           = "ami-06c68f701d8090592"  
  instance_type = "t2.micro"

  tags = {
    Name = "ec2-instance"
  }

  key_name = "my-key-pair"  
}

output "instance_id" {
  value = aws_instance.ec2-instance.id
}

output "instance_public_ip" {
  value = aws_instance.ec2-instance.public_ip
}

resource "local_file" "ec2_details" {
  content  = "New EC2 instance created with ID: ${aws_instance.ec2-instance.id} and IP: ${aws_instance.ec2-instance.public_ip}"
  filename = "ec2_details.txt"
}

resource "random_pet" "my_pet" {
   length = 3
   prefix = "Mr."
}

resource "aws_instance" "instance_a" {
  ami           = "ami-06c68f701d8090592"  
  instance_type = "t2.micro"
  tags = {
    Name = "InstanceA"
  }
  
  key_name = "my-key-pair" 


}

resource "aws_instance" "instance_b" {
  ami           = "ami-06c68f701d8090592"  
  instance_type = "t2.micro"
  tags = {
    Name = "InstanceB"
  }

  key_name = "my-key-pair"

  user_data = <<EOF
#!/bin/bash
mkdir -p /var/www/html/
echo "Instance A Public IP: ${aws_instance.instance_a.public_ip}" > /var/www/html/index.html
EOF

}
