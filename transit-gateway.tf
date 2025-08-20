# Transit Gateway
resource "aws_ec2_transit_gateway" "tgw" {
  description                     = "Project Transit Gateway"
  amazon_side_asn                 = 64512
  default_route_table_association = "enable"
  default_route_table_propagation = "enable"

  tags = {
    Name = "project-tgw"
  }
}

# Attach Primary VPC
resource "aws_ec2_transit_gateway_vpc_attachment" "main_vpc_attachment" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id             = aws_vpc.main.id
  subnet_ids = [
    aws_subnet.private_az1_1.id,
    aws_subnet.private_az2_1.id
  ]

  tags = {
    Name = "main-vpc-to-tgw"
  }
}

# Example: Attach Secondary VPC 1
resource "aws_vpc" "secondary_vpc1" {
  cidr_block = "10.1.0.0/16"

  tags = {
    Name = "secondary-vpc-1"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "secondary_vpc1_attachment" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id             = aws_vpc.secondary_vpc1.id
  subnet_ids         = [] # Buraya secondary VPC'nin subnets ID'leri gelecek

  tags = {
    Name = "secondary-vpc1-to-tgw"
  }
}

# Example: Attach Secondary VPC 2
resource "aws_vpc" "secondary_vpc2" {
  cidr_block = "10.2.0.0/16"

  tags = {
    Name = "secondary-vpc-2"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "secondary_vpc2_attachment" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id             = aws_vpc.secondary_vpc2.id
  subnet_ids         = [] # Buraya secondary VPC'nin subnets ID'leri gelecek

  tags = {
    Name = "secondary-vpc2-to-tgw"
  }
}
