resource "aws_security_group" "roboshop" {

  name        = "roboshop"
  description = "Component SG for Instances"

 dynamic ingress {
    for_each = var.ingress_rules

    content{
         from_port   = ingress.value.port
        to_port     = ingress.value.port
        protocol    = "tcp"
        cidr_blocks = ingress.value.cidr_blocks
    }
   
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "roboshop"
  }
}