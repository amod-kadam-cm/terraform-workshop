
# create vpc
/*resource "aws_vpc" "main" {

  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "aws_ug"
  }
}

# create subnet

resource "aws_subnet" "main" {
  vpc_id            = aws_vpc.main.id
  availability_zone = "ap-south-1a"
  cidr_block        = "10.0.1.0/24"

  tags = {
    Name = "aws-ug-subnet-1a"
  }
}

resource "aws_subnet" "subnet_2" {
  vpc_id            = aws_vpc.main.id
  availability_zone = "ap-south-1b"
  cidr_block        = "10.0.2.0/24"
  tags = {
    Name = "aws-ug-subnet-1b"
  }

}

*/

module "vpc" {

  source  = "terraform-aws-modules/vpc/aws"
  version = "5.19.0"

  cidr = "10.0.0.0/16"
  azs = ["ap-south-1a", "ap-south-1b"]
  public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnet_tags = {
    "Name" = "aws-ug-subnets",
  }
  public_subnet_tags_per_az = {
    "ap-south-1a" = {
      "Name" = "aws-ug-subnet-1a"
    },
    "ap-south-1b" = {
      "Name" = "aws-ug-subnet-1b"
    }
  }

  vpc_tags = {

    "Name" = "aws-ug"
  }
}


/*
resource "aws_instance" "app_server" {
  # Amazon Linux 2023
  ami = "ami-0ddfba243cbee3768"
  # Cheapest one
  instance_type = var.instance_type

  # create ec2 instance in the subnet of the vpc
  subnet_id = aws_subnet.main.id

}
*/

module "ec2-instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "5.7.1"

  ami           = var.ami
  instance_type = var.instance_type
  name          = "aws-ug-demo-instance"

  subnet_id = module.vpc.public_subnets[0]
}



/*

# create database / RDS - MySQL Serverless 2
resource "aws_rds_cluster" "example" {
  cluster_identifier = "aws-ug-cluster"
  engine             = "aurora-mysql"
  engine_mode        = "provisioned"
  engine_version     = "8.0.mysql_aurora.3.05.2"
  database_name      = "aws_ug"
  master_username    = "admin"
  master_password    = "Workshop$2025"
  storage_encrypted  = true

  skip_final_snapshot = true // should be enabled for DEV
  # db_subnet_group for newly created VPC

  db_subnet_group_name = aws_db_subnet_group.auroa_mysql.name

  serverlessv2_scaling_configuration {
    max_capacity = 1.0
    min_capacity = 0.5
    #seconds_until_auto_pause = 600
  }

}

resource "aws_rds_cluster_instance" "example" {
  cluster_identifier = aws_rds_cluster.example.id
  instance_class     = "db.serverless"
  engine             = aws_rds_cluster.example.engine
  engine_version     = aws_rds_cluster.example.engine_version


}
# create a DB Subnet Group 
resource "aws_db_subnet_group" "auroa_mysql" {
  name = "auroa_mysql"
  // get the subnet_ids from the vpc
  subnet_ids = [aws_subnet.main.id, aws_subnet.subnet_2.id]

  tags = {
    Name = "aurora-db-subnet-group"
  }
}

data "aws_subnets" "aurora_subnet_ids" {

  filter {
    name   = "vpc-id"
    values = [aws_vpc.main.id]
  }
}
*/