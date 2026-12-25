resource "aws_instance" "local_demo" {

  ami           = "ami-0055977a6e828a4f4"
  instance_type = local.instance_type

  vpc_security_group_ids = [aws_security_group.local_demo.id]
  tags = local.ec2_tags

}


resource "aws_security_group" "local_demo" {
  name        = "local-demo"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port   = var.from_port
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr
  }

  tags = {
    Name = "local-demo"
  }
}
