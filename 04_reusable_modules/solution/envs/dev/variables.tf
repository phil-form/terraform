variable "region" { default = "us-east-1" }
variable "env" { default = "dev" }
variable "ami" {
  type = string
  default = "ami-0c55b159cbfafe1f0" # Amazon Linux 2
}
variable "key_name" {
  type = string
  default = "my-key-pair"
}
variable "db_username" { default = "admin" }
variable "db_password" { default = "changeme123!" }
