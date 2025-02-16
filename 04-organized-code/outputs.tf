
output "user_information" {

  value     = var.user_information
  sensitive = true

}

output "instance_id" {
  value = aws_instance.app_server.id

}

