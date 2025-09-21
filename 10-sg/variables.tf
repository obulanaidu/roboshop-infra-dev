variable "project" {
    type = string
    default = "roboshop"
}

variable "environment"{
    type = string
    default = "dev"
}


variable "frontend_sg_name" {
    default = "frontend"
}

variable "frontend_sg_description" {
    default = "created sg for for instance"
}

