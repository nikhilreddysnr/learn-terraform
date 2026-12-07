variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
    description = "AMI ID of ec2 instance"
  
}


variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "Instance Type of ec2 instance"
  
}

variable "ec2_tags" {
    type = map
    default = {
        Name = "roboshop-mongodb"
        Environment = "dev"
        Project = "roboshop"
        Terraform = true
        Component = "mongodb"
    }
 
}


variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "from_port" {
    type = number
    default = 0
  
}

variable "to_port" {
    type = number
    default = 0
  
}
