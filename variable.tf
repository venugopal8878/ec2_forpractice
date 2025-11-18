variable "name"{
    type=string
    default ="ec2"
}

variable "instance_name"{
    default="t2.micro"
}

variable "environment"{
    type = string
    default ="dev"
}

variable "security_group_name" {
    type= string
    default = "security_group"
  
}

variable "allowed_ports" {
    type =list(number)
    default = [22, 80, 443]
  
}