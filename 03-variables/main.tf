terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.87.0"
    }
  }

  # adding remote backend

  backend "s3" {
    # versioning is enabled on this bucket
    bucket = "terraform-state-demo-amod"
    key    = "remote-backend-aws-ug-mumbai"
    region = "ap-south-1"
    # Experimental, Optional) Whether to use a lockfile for locking the state file. Defaults to false.
    use_lockfile = "true"
  }
}



provider "aws" {

  region = "ap-south-1"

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


# variables

variable "instance_type" {
  description = "Instance type to be created"
  type        = string
  #default     = "t2.nano"
}

variable "ami" {
  description = "Amazon Machine image to use"
  type        = string
  default     = "ami-0ddfba243cbee3768"

  validation {
    condition     = length(var.ami) > 4 && substr(var.ami, 0, 4) == "ami-"
    error_message = "The image_id value must be a valid AMI id, starting with \"ami-\"."

  }
}

variable "user_information" {
  type = object({
    name    = string
    address = string
  })
  sensitive = true
  default = {
    name    = "amod"
    address = "Mumbai"
  }
}

output "user_information" {

  value     = var.user_information
  sensitive = true

}

output "instance_id" {
  value = aws_instance.app_server.id

}


