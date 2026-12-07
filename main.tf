# resources to add
resource "aws_s3_object" "challenge" {
  bucket = "terraform-state-group1-tekup-2026"
  key    = "/challenge/medmassousdemo1.txt"
  content = "Hello, this is a test file for the S3 bucket."
  
}
resource "aws_vpc" "challenge_vpc" {
  cidr_block = " 10.0.0.0/16"
  tags = {
    Name = "challenge_vpc"
  } 
}