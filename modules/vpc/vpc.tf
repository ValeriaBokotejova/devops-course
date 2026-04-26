resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "public_1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnets[0]
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true

  tags = {
    Name                                   = "${var.vpc_name}-public-1"
    "kubernetes.io/role/elb"               = "1"
    "kubernetes.io/cluster/lesson-8-9-eks" = "shared"
  }
}

resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnets[1]
  availability_zone       = var.availability_zones[1]
  map_public_ip_on_launch = true

  tags = {
    Name                                   = "${var.vpc_name}-public-2"
    "kubernetes.io/role/elb"               = "1"
    "kubernetes.io/cluster/lesson-8-9-eks" = "shared"
  }
}

resource "aws_subnet" "public_3" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnets[2]
  availability_zone       = var.availability_zones[2]
  map_public_ip_on_launch = true

  tags = {
    Name                                   = "${var.vpc_name}-public-3"
    "kubernetes.io/role/elb"               = "1"
    "kubernetes.io/cluster/lesson-8-9-eks" = "shared"
  }
}

resource "aws_subnet" "private_1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnets[0]
  availability_zone = var.availability_zones[0]

  tags = {
    Name                                   = "${var.vpc_name}-private-1"
    "kubernetes.io/role/internal-elb"      = "1"
    "kubernetes.io/cluster/lesson-8-9-eks" = "shared"
  }
}

resource "aws_subnet" "private_2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnets[1]
  availability_zone = var.availability_zones[1]

  tags = {
    Name                                   = "${var.vpc_name}-private-2"
    "kubernetes.io/role/internal-elb"      = "1"
    "kubernetes.io/cluster/lesson-8-9-eks" = "shared"
  }
}

resource "aws_subnet" "private_3" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnets[2]
  availability_zone = var.availability_zones[2]

  tags = {
    Name                                   = "${var.vpc_name}-private-3"
    "kubernetes.io/role/internal-elb"      = "1"
    "kubernetes.io/cluster/lesson-8-9-eks" = "shared"
  }
}

resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name = "${var.vpc_name}-nat-eip"
  }
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_1.id

  tags = {
    Name = "${var.vpc_name}-nat"
  }

  depends_on = [aws_internet_gateway.igw]
}