resource "aws_vpc" "web_vpc" {
    cidr_block = ["10.0.0.0/16"]

    tags = {
      Name = "server_vpc"
    }
}

resource "aws_subnet" "public_Subnet" {
  vpc_id                    = aws_vpc.web_vpc.id
  cidr_block                = ["10.0.1.0/16"]
  availability_zone         = "ap-south-1a"
  map_public_ip_on_launch   = true

  tags =  {
    Name = "public-subnet"
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.web_vpc.id
  cidr_block        = ["10.0.2.0/16"]
  availability_zone = "ap-south-1a"
  
  tags = {
    Name = "private-subnet"
  }
}

resource "aws_internet_gateway" "server_IGW" {
    vpc_id        = aws_vpc.web_vpc.id

    tags = {
      Name = "dev-igw"
    }
}

resource "aws_route_table" "connet_igw" {
  vpc_id    = aws_vpc.web_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.server_IGW.id
  }

  tags = {
    Name = "Public-route-table"
  }
}

resource "aws_route_table_association" "assocaite" {
  subnet_id         = aws_subnet.public_Subnet.id
  route_table_id    = aws_route_table.connet_igw.id
}

resource "aws_eip" "nat_eip" {
  domain = vpc
}

resource "aws_nat_gateway" "nat_gateway" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_Subnet.id

  depends_on = [ 
    aws_internet_gateway.server_IGW
   ]
   

   tags = {
    Name = "dev-nat"
   }
}

resource "aws_route_table" "name" {
  vpc_id = aws_vpc.web_vpc.id

  route {
    nat_gateway_id = aws_nat_gateway.nat_gateway.id
    cidr_block = "0.0.0.0/0"
  }

  tags =  {
    Name = "private-route-table"
  }
}

resource "aws_route_table_association" "associate" {
  subnet_id = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.name.id
}