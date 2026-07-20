variable "name" { type = string }
variable "vpc_id" { type = string }
variable "public_subnet_ids" { type = list(string) }
variable "private_subnet_ids" { type = list(string) }
variable "ami_id" {
  type        = string
  description = "AMI with your app baked in, or a base AMI + user_data"
}
variable "instance_type" {
  type    = string
  default = "t3.micro"
}
variable "app_port" {
  type    = number
  default = 8080
}
variable "health_check_path" {
  type    = string
  default = "/health"
}
variable "user_data" {
  type    = string
  default = "#!/bin/bash\necho 'bootstrap your app here'\n"
}
variable "min_size" {
  type    = number
  default = 2
}
variable "max_size" {
  type    = number
  default = 6
}
variable "desired_capacity" {
  type    = number
  default = 2
}
variable "tags" {
  type    = map(string)
  default = {}
}
