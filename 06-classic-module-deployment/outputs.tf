output "vpc_id" {
  value = module.vpc.vpc_id
}
output "public_subnets" {

  value = module.vpc.public_subnets
}

output "instance_id" {
  value = module.ec2-instance.id
}
