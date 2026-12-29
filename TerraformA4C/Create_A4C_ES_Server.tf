provider "aws" {
    region = "eu-west-3"
    access_key = var.access_key
    secret_key = var.secret_key    
}

resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic"
  vpc_id      = "vpc-c7bce1ae"

  ingress {
    description      = "HTTP"
    from_port        = 8088
    to_port          = 8088
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  ingress {
    description      = "TLS from VPC"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "allow_tls"
  }
}

data "aws_vpc" "notre_vpc" {
  tags = {
    Name = "VPC_SDF"
  }
} 

resource "aws_route53_zone" "a4c_zone" {
  name = "a4c.amazon.com"

  vpc {
    vpc_id = data.aws_vpc.notre_vpc.id  
  }
}

data "aws_instances" "yorc_running_instance" {
  instance_state_names = ["running"]
  instance_tags = {
    Name = "YORC ES CONSUL a la sauce SDF"
  }  
}

resource "aws_route53_record" "a4c_dns_record" {
  zone_id = aws_route53_zone.a4c_zone.zone_id
  name    = "yorc_sdf"
  type    = "A"
  ttl     = "300"
  records = data.aws_instances.yorc_running_instance.private_ips
}


resource "aws_instance" "server_a4c_es" {
    #ami = "ami-0042da0ea9ad6dd83"
    ami = "ami-033a2be8ed73f1a10"
    instance_type = "t2.large"
    key_name = "key-access-a4c-platform"
    security_groups = ["allow_tls"]
    tags = {
     Name = "A4C ECS sauce SDF"
    }
}

output "ip_a4c" {
  value = aws_instance.server_a4c_es.public_ip
}