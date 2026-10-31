
output "instance_id" {
  description = "The instance ID for the dev EC2 instance"
  value       = module.multi_instances_module.instance_id
}


output "public_ip" {
  description = "The public IP address of the dev EC2 instance"
  value       = module.multi_instances_module.public_ip
}

output "public_dns" {
  description = "The public DNS name of the dev EC2 instance"
  value       = module.multi_instances_module.public_dns
}



