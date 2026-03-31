variable "ec2_instance_type" {
    default = "t2.micro"
    type = string
  
}

variable "ec2_ami" {
    default = "ami-05d2d839d4f73aafb"
    type = string
  
}

variable "ec2_volume" {
    default = 15
    type = number
  
}