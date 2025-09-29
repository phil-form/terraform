provider "aws" {
  region = var.region

  access_key                  = "anaccesskey"
  secret_key                  = "asecretkey"
  s3_use_path_style           = true
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = "http://localhost:4566"
  }
}

data "aws_availability_zones" "az" {}

module "network" {
  source            = "../../modules/network"
  cidr_block        = "10.0.0.0/16"
  private_subnets   = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets    = ["10.0.101.0/24"]
  availability_zones = data.aws_availability_zones.az.names
  env               = var.env
}

module "compute" {
  source     = "../../modules/compute"
  ami        = var.ami
  instance_type = "t3.micro"
  subnet_ids = module.network.public_subnet_ids
  vpc_id     = module.network.vpc_id
  key_name   = var.key_name
  env        = var.env
}

# module "db" {
#   source           = "../../modules/db"
#   instance_class   = "db.t3.micro"
#   username         = var.db_username
#   password         = var.db_password
#   db_name          = "appdb"
#   subnet_ids       = module.network.private_subnet_ids
#   security_group_id = module.compute.instance_id # simplification: en réalité il faudrait un SG DB
#   env              = var.env
# }
