# Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "project-igw"
  }
}

# Public Route Table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-rt"
  }
}

# Associate Public Subnets with Public Route Table
resource "aws_route_table_association" "public_az1" {
  subnet_id      = aws_subnet.public_az1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_az2" {
  subnet_id      = aws_subnet.public_az2.id
  route_table_id = aws_route_table.public.id
}

# Private Route Table (AZ1)
resource "aws_route_table" "private_az1" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "private-rt-az1"
  }
}

resource "aws_route_table_association" "private_az1_1" {
  subnet_id      = aws_subnet.private_az1_1.id
  route_table_id = aws_route_table.private_az1.id
}

resource "aws_route_table_association" "private_az1_2" {
  subnet_id      = aws_subnet.private_az1_2.id
  route_table_id = aws_route_table.private_az1.id
}

# Private Route Table (AZ2)
resource "aws_route_table" "private_az2" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "private-rt-az2"
  }
}

resource "aws_route_table_association" "private_az2_1" {
  subnet_id      = aws_subnet.private_az2_1.id
  route_table_id = aws_route_table.private_az2.id
}

resource "aws_route_table_association" "private_az2_2" {
  subnet_id      = aws_subnet.private_az2_2.id
  route_table_id = aws_route_table.private_az2.id
}

# Elastic IP for NAT Gateways
resource "aws_eip" "nat_eip_az1" {
  domain = "vpc"

  tags = {
    Name = "nat-eip-az1"
  }
}

resource "aws_eip" "nat_eip_az2" {
  domain = "vpc"

  tags = {
    Name = "nat-eip-az2"
  }
}

# NAT Gateway in AZ1
resource "aws_nat_gateway" "nat_az1" {
  allocation_id = aws_eip.nat_eip_az1.id
  subnet_id     = aws_subnet.public_az1.id

  tags = {
    Name = "nat-az1"
  }
}

# NAT Gateway in AZ2
resource "aws_nat_gateway" "nat_az2" {
  allocation_id = aws_eip.nat_eip_az2.id
  subnet_id     = aws_subnet.public_az2.id

  tags = {
    Name = "nat-az2"
  }
}

# Update Private Route Table AZ1 → NAT Gateway AZ1
resource "aws_route" "private_az1_nat" {
  route_table_id         = aws_route_table.private_az1.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_az1.id
}

# Update Private Route Table AZ2 → NAT Gateway AZ2
resource "aws_route" "private_az2_nat" {
  route_table_id         = aws_route_table.private_az2.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_az2.id
}
