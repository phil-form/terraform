output "aws_public_ip" {
  value = module.aws_compute.public_ip
}

output "gcp_public_ip" {
  value = module.gcp_compute.public_ip
}
