# resources to add
resource "aws_s3_object" "challenge" {
  bucket = "terraform-state-group1-tekup-2026"
  key    = "/challenge/medmassousdemo1.txt"
  content = "Hello, this is a test file for the S3 bucket."
  
}
resource "aws_vpc" "challenge_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "challenge_vpc"
  } 
}
# Mouhib's addition: public subnet inside the challenge VPC
resource "aws_subnet" "mouhib_subnet" {
  vpc_id                  = aws_vpc.challenge_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name  = "mouhib_subnet"
    Owner = "Mouhib Hamzaoui"
  }
}
resource "aws_internet_gateway" "sfaxi_igw" {
  vpc_id = aws_vpc.challenge_vpc.id

  tags = {
    Name = "sfaxi_igw"
  }
}

# Adam's addition: security group inside the challenge VPC
resource "aws_security_group" "adam_sg" {
  name        = "adam_sg"
  description = "Security group added by Adam for the Terraform challenge"
  vpc_id      = aws_vpc.challenge_vpc.id

  tags = {
    Name  = "adam_sg"
    Owner = "Adam"
  }
}

resource "aws_vpc_security_group_ingress_rule" "adam_allow_http" {
  security_group_id = aws_security_group.adam_sg.id
  description       = "Allow HTTP inbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "adam_allow_all_egress" {
  security_group_id = aws_security_group.adam_sg.id
  description       = "Allow all outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

