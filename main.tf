provider "aws"{
    region = "us-west-2"

}
resource "aws_security_group" "my_security_group" {
    name        = "var.security_group"
    description = "My security group"
   
    ingress {
        from_port   = 8080
        to_port     = 808-
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
}
    ingress
    {
         from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port   = 0
        to_port     = 65535
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tag= {
        Name = var.my_security_group

    }
}

resource "aws_instance" "my_instance" {
    ami           = var.ami_id
    key_name     = var.key_name
    instance_type = var.instance_type
    security_groups = [aws_security_group.my_security_group.name]

    tags = {
        Name = var.tag_name
    }
}

#cresate elastic ip address
resource "aws_eip" "my_instance" {
    vpc = true
    instance = aws_instance.my_instance.id
    tags = {
        Name = "my_elastic_ip"
    }
}