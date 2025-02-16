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

  # adding remote backend
 /*  backend "s3" {
    # versioning is enabled on this bucket
    bucket = "terraform-state-demo-amod"
    key    = "remote-backend-aws-ug-mumbai"
    region = "ap-south-1"
    # dynamodb for locking
    dynamodb_table = "terraform-locks"

  } */

}



provider "aws" {

  region = "ap-south-1"

}

resource "aws_instance" "app_server" {
  # Amazon Linux 2023
  ami = "ami-0ddfba243cbee3768"
  # Cheapest one
  instance_type = "t2.nano"
  tags = {
    Name                 = "ExampleAppServerInstance"
    event                = "AWS User Group Mumbai"
    author               = "amod.kadam"
    venue                = "Andheri"
    lock_test            = "i am using it"
    backend_migrate_test = "worked ?"
  }
}

