module "web_server" {
  source = "./modules/ec2"

  ami_id        = "ami-xxxxxxxx"
  instance_type = "t3.micro"
  instance_name = "web-server"
}