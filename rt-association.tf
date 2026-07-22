resource "aws_route_table_association" "rt-association" {
    subnet_id = aws_subnet.my-subnet.id
    route_table_id = aws_route_table.rt.id
}