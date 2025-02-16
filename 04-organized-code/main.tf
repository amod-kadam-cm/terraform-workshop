provider "aws" {

  region = var.region //"ap-south-1"

}

resource "aws_instance" "app_server" {
  # Amazon Linux 2023
  ami = "ami-0ddfba243cbee3768"
  # Cheapest one
  instance_type = var.instance_type
  tags = {
    Name   = "ExampleAppServerInstance"
    event  = "AWS User Group Mumbai"
    author = "amod.kadam"
    venue  = "Andheri"
    date   = "22-Feb-2025"
  }
}



