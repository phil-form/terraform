variable "count" { type = number }
variable "ami" { type = string }
variable "instance_type" { type = string }
variable "subnet_id" { type = string }
variable "security_group_ids" { type = list(string) }
variable "user_data" {
  type = string
  default = ""
}
variable "disk_size" {
  type = number
  default = 10
}
variable "availability_zones" { type = list(string) }
variable "tags" {
  type = map(string)
  default = {}
}
