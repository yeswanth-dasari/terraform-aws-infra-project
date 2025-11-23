variable "name" { type = string }
variable "subnet_ids" { type = list(string) }
variable "ami" { type = string }
variable "instance_type" { type = string }
variable "user_data" { type = string }
variable "vpc_id" { type = string }
variable "tags" { type = map(string) }