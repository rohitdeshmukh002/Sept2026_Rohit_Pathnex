provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "server_ec2" {

  for_each = toset(["node1", "node2"])

  ami           = "ami-088eb9d59b000755d"
  instance_type = "t3.micro"
  key_name      = data.aws_key_pair.existing.key_name

  tags = {
    Name = each.value
  }

}

data "aws_key_pair" "existing" {
  key_name = "server1"
}

output "node_public_ip" {
  value = [
    for instance in aws_instance.server_ec2 :
    instance.public_ip
  ]
}