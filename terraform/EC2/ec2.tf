resource "aws_instance" "server" {
  ami                       = var.ami-id
  instance_type             = var.instance_type
  vpc_security_group_ids    = [ aws_security_group.server-sg.id ]

  root_block_device {
    volume_type = "gp3"
    volume_size = 20
  }

  tags = {
    Environment = "web-${ var.environment }"
    Project     = var.project_name
  }
}


resource "aws_security_group" "server-sg" {
  name          = "Server-sg"
  description   = "this is the security group for the sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }  

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}