provider "aws" {
    region = "us-east-1" 
    }
resource "aws_instance" "jenkins" {
    ami = "ami-0b09ffb6d8b58ca91"
    instance_type = "t3.micro"
    count = 3
    key_name = "06/12/25"
    vpc_security_group_ids = ["sg-0021a3b779ec67fc3"]
    tags = {
       Name = "ec2_jenkins"
    }
   user_data = file("jenkins-installation.sh")
}

