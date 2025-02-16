


# create vpc
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

# create subnet

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Main"
  }
}

resource "aws_instance" "app_server" {
  # Amazon Linux 2023
  ami = "ami-0ddfba243cbee3768"
  # Cheapest one
  instance_type = var.instance_type

  # create ec2 instance in the subnet of the vpc
  subnet_id = aws_subnet.main.id

  tags = {
    Name   = "ExampleAppServerInstance"
    event  = "AWS User Group Mumbai"
    author = "amod.kadam"
    venue  = "Andheri"
    date   = "22-Feb-2025"
  }
}
