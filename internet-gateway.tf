resource "aws_internet_gateway" "vpc-gateway" {
  vpc_id = aws_vpc.my-vpc.id
}