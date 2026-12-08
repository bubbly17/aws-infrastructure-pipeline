
output "jenkins_instance_id" {
  description = "Jenkins EC2 instance ID"
  value       = aws_instance.jenkins.id
}

output "jenkins_public_ip" {
  description = "Public IP address of Jenkins server"
  value       = aws_instance.jenkins.public_ip
}

output "jenkins_public_dns" {
  description = "Public DNS name of Jenkins server"
  value       = aws_instance.jenkins.public_dns
}

output "management_vpc_id" {
  description = "Management VPC ID"
  value       = aws_vpc.management.id
}

output "jenkins_security_group_id" {
  description = "Jenkins security group ID"
  value       = aws_security_group.jenkins.id
}

output "ansible_transfer_bucket_name" {
  description = "S3 bucket used for Ansible SSM file transfers"
  value       = aws_s3_bucket.ansible_transfer.bucket
}