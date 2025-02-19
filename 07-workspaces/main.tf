
resource "aws_instance" "app_server" {
  # Amazon Linux 2023
  ami = var.ami
  # Cheapest one
  instance_type = var.instance_type

  tags = {
    name         = join("-", [terraform.workspace, "-instance"])
    tf_workspace = terraform.workspace
  }
}


