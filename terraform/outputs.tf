output "vpc_id" {
  description = "ID of the VPC."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = module.subnets.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = module.subnets.private_subnet_ids
}

output "security_group_id" {
  description = "ID of the web security group."
  value       = module.web_sg.security_group_id
}

output "instance_id" {
  description = "ID of the EC2 instance."
  value       = module.web.instance_id
}

output "public_ip" {
  description = "Public IP of the EC2 instance."
  value       = module.web.public_ip
}

output "app_url" {
  description = "URL of the Tic-Tac-Toe app."
  value       = var.app_port == 80 ? "http://${module.web.public_ip}" : "http://${module.web.public_ip}:${var.app_port}"
}

output "ssh_command" {
  description = "SSH command for the instance."
  value       = "ssh -i ${var.key_name}.pem ubuntu@${module.web.public_ip}"
}
