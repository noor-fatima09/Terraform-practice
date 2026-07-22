variable "cidr" {
  default = "10.0.0.0/16"
  description = "default vpc cidr for practice"
  type = string
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
  description = "public subnet for ec2-instance"
  type = string
}

variable "availability_zone" {
  default = "us-east-1b"
  type = string
}

variable "ami" {
  default = "ami-0bd08c9d4aa9f0bc6"
  description = "ami(ubuntu) for ec2-instance"
  type = string
}

variable "instance_type" {
  default = "t2.micro"
  description = "instance type for ec2-instance"
  type = string
}

variable "volume_type" {
  default = "gp3"
  description = "volume type for ec2-instance"
  type = string
}