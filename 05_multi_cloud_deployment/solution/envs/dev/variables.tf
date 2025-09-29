variable "env" { default = "dev" }

# --- AWS ---
variable "aws_region" { default = "us-east-1" }
variable "aws_ami" { type = string }
variable "aws_subnet_id" { type = string }
variable "aws_security_group_id" { type = string }
variable "aws_key_name" { type = string }

# --- GCP ---
variable "gcp_project" { type = string }
variable "gcp_region" { default = "us-central1" }
variable "gcp_zone" { default = "us-central1-a" }
variable "gcp_image" { default = "debian-cloud/debian-11" }
variable "gcp_network" { default = "default" }
variable "gcp_subnetwork" { default = "default" }
