variable "project" {
  type    = string
  default = "portfolio"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "azs" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b"]
}

variable "ami_id" {
  description = "Base AMI (e.g. latest Amazon Linux 2023) to use for the ASG"
  type        = string
}
