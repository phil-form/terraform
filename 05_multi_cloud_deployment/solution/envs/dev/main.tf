terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

provider "google" {
  project = var.gcp_project
  region  = var.gcp_region
}

# --- AWS Compute ---
module "aws_compute" {
  source = "../../modules/compute_aws"

  ami               = var.aws_ami
  instance_type     = "t3.micro"
  subnet_id         = var.aws_subnet_id
  security_group_ids = [var.aws_security_group_id]
  key_name          = var.aws_key_name
  env               = var.env
}

# --- GCP Compute ---
module "gcp_compute" {
  source = "../../modules/compute_gcp"

  machine_type = "e2-micro"
  zone         = var.gcp_zone
  image        = var.gcp_image
  network      = var.gcp_network
  subnetwork   = var.gcp_subnetwork
  env          = var.env
}
