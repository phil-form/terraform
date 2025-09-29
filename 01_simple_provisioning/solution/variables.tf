variable "region" {
  type    = string
  default = "us-east-1"
}

variable "ami_id" {
  type    = string
  description = "AMI ID à utiliser (défini par l'utilisateur)"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/id_rsa.pub"
}
