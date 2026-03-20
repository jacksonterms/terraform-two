provider "aws" {
  region = "us-east-1"
}  


resource "aws_vpc" "development_vpc" {
 cidr_block = var.cidr_block[0].cidr_block
 tags = {
    Name: var.cidr_block[0].name
  }
 
}

resource "aws_subnet" "dev-subnet-1" {
  vpc_id = aws_vpc.development_vpc.id
  cidr_block = var.cidr_block[1].cidr_block
  availability_zone = "us-east-1a"

  tags = {
    Name: var.cidr_block[1].name
  }
}

output "dev-vpc-id" {
  value = aws_vpc.development_vpc.id
}

output "dev-subnet-1-id" {
  value = aws_subnet.dev-subnet-1.id
}

