

terraform init

terraform plan -var instance_type=t2.large
terraform apply

terraform state list

terraform state show module.vpc.aws_subnet.public[0]