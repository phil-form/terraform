provider "aws" {
  region = var.aws_region
}

provider "google" {
  project = var.gcp_project
  region  = var.gcp_region
}

# Exemple d'appel de module qui accepte un provider spécifique
module "aws_compute" {
  source = "./modules/compute"
  providers = { aws = aws }
  # autres variables...
}

module "gcp_compute" {
  source = "./modules/compute_gcp"
  providers = { google = google }
}
