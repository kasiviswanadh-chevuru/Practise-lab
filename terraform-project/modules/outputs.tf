
output "instance_id" {
  description = "The instance ID for the dev EC2 instance"
  value       = [for instance in aws_instance.dev_server : instance.id]
}


output "public_ip" {
  description = "The public IP address of the dev EC2 instance"
  value       = [for instance in aws_instance.dev_server : instance.public_ip]
}

output "public_dns" {
  description = "The public DNS name of the dev EC2 instance"
  value       = [for instance in aws_instance.dev_server : instance.public_dns]
}



