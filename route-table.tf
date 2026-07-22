resource "aws_route_table" "rt" {
    #aws_route_table doesn't have a name argument
  vpc_id = aws_vpc.my-vpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.vpc-gateway.id
    }

tags = {
    Name = "my-rt"
  }
}