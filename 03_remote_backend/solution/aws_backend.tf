terraform {
  backend "s3" {
    bucket         = "my-tf-state-bucket-<unique>"
    key            = "envs/dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tf-state-lock"
    encrypt        = true
  }
}
