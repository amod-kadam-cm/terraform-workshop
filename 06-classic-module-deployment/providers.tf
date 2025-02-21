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
    key    = "aws-ug-mumbai-06-classic-module-deployment"
    region = "ap-south-1"
    # Experimental, Optional) Whether to use a lockfile for locking the state file. Defaults to false.
    use_lockfile = "true"
  }
}

provider "aws" {

  region = var.region //"ap-south-1"

  default_tags {
    tags = {
      event  = "AWS User Group Mumbai"
      author = "amod.kadam"
      venue  = "ITM Design School - Andheri "
      date   = "22-Feb-2025"

    }

  }

}