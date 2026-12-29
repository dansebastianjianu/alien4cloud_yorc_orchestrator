provider "aws" {
    region = "eu-west-3"
    access_key = var.access_key
    secret_key = var.secret_key  
}



resource "aws_security_group" "allow_tls_for_yorc" {
  name        = "allow_tls_for_yorc"
  description = "Allow TLS inbound traffic"
  vpc_id      = "vpc-c7bce1ae"

  ingress {
    description      = "HTTP"
    from_port        = 9000
    to_port          = 9000
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

   ingress {
    description      = "HTTP"
    from_port        = 9200
    to_port          = 9200
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  ingress {
    description      = "HTTP"
    from_port        = 8500
    to_port          = 8500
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
    Name = "allow_tls_for_yorc"
  }
}

resource "aws_eip" "lb" {
  instance = aws_instance.server_yorc_consul_es.id
  vpc      = true
  tags = {
     Name = "YORC ES CONSUL a la sauce SDF"
    }
}


resource "aws_instance" "server_yorc_consul_es" {
    #ami = "ami-0042da0ea9ad6dd83"
    ami = "ami-02b9d6d611eed8c69"
    instance_type = "t2.large"
    key_name = "key-access-a4c-platform"
    security_groups = ["allow_tls_for_yorc"]
    tags = {
     Name = "YORC ES CONSUL a la sauce SDF"
    }
}

output "ip_yorc" {
  value = aws_instance.server_yorc_consul_es.public_ip
}