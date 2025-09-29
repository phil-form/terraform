variable "region" { default = "us-east-1" }
variable "node_count" {
  type = number
  default = 3
}
variable "ami" { type = string }
variable "instance_type" { default = "t3.small" }
variable "subnet_id" { type = string }
variable "security_group_ids" { type = list(string) }
variable "user_data" {
  type = string
  default = ""
}
variable "disk_size" {
  type = number
  default = 20
}
variable "tags" {
  type = map(string)
  default = {}
}
