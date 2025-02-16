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