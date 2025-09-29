terraform {
  backend "gcs" {
    bucket = "my-terraform-state-bucket-<unique>"
    prefix = "envs/dev"
  }
}
