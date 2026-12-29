variable "instances" {
  default = {
    dev  = "t3.small"
    qa   = "t2.medium"
    prod = "t3.large"
  }
}

resource "aws_instance" "servers" {
    for_each        = var.instances
    ami             = "ami-dsas3123csdfasd"
    instance_type   = each.value

    tags = {
      Name =  each.key
    }
}

locals {
  environment   = "dev"
  project       = "recruitment"
  common_tags   = {
    Environment = "dev"
    Project     = "recuritment"
    ManagedBy   = "Terraform"
  }
}

resource "aws_instance" "server" {
    ami             = "ami-dsfsd3213sdfdsfds"
    instance_type   = "t2.micro"

    tags = {
      Name = locals.common_tags.Enviornment
    }
}

output "instance_id" {
  description = "ec2 instance ID"
  value       = aws_instance.web.id
}

output "public_ip" {
  value = aws_instance.web.public_ip
}

terraform {
  backend "s3" {
    bucket          = "company-terrafrom-state"
    key             = "dev/terraform-state"
    region          = "ap-south-1"
    use_lockfile    = true
  }
}

#data block
data "aws_key_pair" "existing" {
  key_name = "server1"
}

resource "aws_instance" "web" {
  ami           = "ami-088eb9d59b000755d"
  instance_type = "t3.micro"

  key_name = data.aws_key_pair.existing.key_name
}

#count 
resource "aws_instance" "web" {
  count         = 3
  ami           = "ami-088eb9d59b000755d"
  instance_type = "t3.micro"

  tags = {
    Name = "web-${count.index}"
  }
}

# For each
variable "instances" {
  default = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.medium"
  }
}

resource "aws_instance" "web" {
  for_each      = var.instances
  ami           = "ami-088eb9d59b000755d"
  instance_type = each.value

  tags = {
    Name = each.key
  }
}

# depends_on
resource "aws_s3_bucket" "app" {
  bucket = "my-application-demo-bucket"
}

resource "aws_instance" "web" {
  ami           = "ami-088eb9d59b000755d"
  instance_type = "t3.micro"

  depends_on = [
    aws_s3_bucket.app
  ]
}


variable "server" {
  type = object({
    name          = string
    instance_type = string
    volume_size   = number
    monitoring    = bool
  })

  default = {
    name          = "web-server"
    instance_type = "t3.micro"
    volume_size   = 20
    monitoring    = true
  }
}