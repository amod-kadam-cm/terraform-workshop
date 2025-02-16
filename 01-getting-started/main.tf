terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.87.0"
    }
  }
}

provider "aws" {

  region = "ap-south-1"

}

resource "aws_instance" "app_server" {
  # Amazon Linux 2023
  ami = "ami-0ddfba243cbee3768"
  # Cheapest one
  instance_type = "t2.nano"
  #instance_type = "t3.micro"

  tags = {
    # Name = "ExampleAppServerInstance"
    # Part 2
    event  = "AWS User Group Mumbai"
    author = "amod.kadam"
    venue  = "Andheri"
  }
}

