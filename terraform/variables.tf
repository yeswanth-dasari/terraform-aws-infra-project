variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "project_name" {
  type = string
  default = "devops-demo"
}

variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type = list(string)
  default = ["10.0.1.0/24","10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type = list(string)
  default = ["10.0.11.0/24","10.0.12.0/24"]
}

variable "ami_id" {
  type = string
  default = "ami-0c94855ba95c71c99" # replace with region-appropriate ami
}

variable "instance_type" {
  type = string
  default = "t3.micro"
}

variable "tags" {
  type = map(string)
  default = {
    Owner = "yeswanth"
    Environment = "dev"
  }
}
