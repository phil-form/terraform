provider "aws" { region = var.region }

data "aws_availability_zones" "az" {}

module "node" {
  source = "./modules/node"
  count  = var.node_count
  ami    = var.ami
  instance_type = var.instance_type
  subnet_id = var.subnet_id
  security_group_ids = var.security_group_ids
  user_data = var.user_data
  disk_size = var.disk_size
  availability_zones = data.aws_availability_zones.az.names
  tags = var.tags
}

output "nodes_public_ips" {
  value = module.node.public_ips
}
