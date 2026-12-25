resource "aws_instance" "provisioners" {

    ami = "ami-0055977a6e828a4f4"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.provisioners.id]

    provisioner "local-exec" {

      command = "echo  ${self.public_ip} > inventory.ini"
    }

    provisioner "local-exec" {

        command = "echo Instance Created"
      
    }



    provisioner "local-exec" {
      
      when = destroy
      command = "echo 'Instance is going to be destroyed'"
    }
  

    connection {
      type = "ssh"
      user = "ec2-user"
      password = "DevOps321"
      host = self.public_ip
    }

    provisioner "file" {
      
      source = "bootstrap.sh"
     destination = "/tmp/bootstrap.sh"
    }

    provisioner "remote-exec" {

        inline = [ 
            "chmod +x /tmp/bootstrap.sh",
            "sudo sh /tmp/bootstrap.sh"
         ]
      
    }

    provisioner "remote-exec" {
      
      when = destroy

      inline = [ 
        "sudo systemctl stop nginx"
       ]
    }

  tags = {
    Name = "roboshop-provsioners"
  }
}

resource "aws_security_group" "provisioners" {

    name = "provisioners"
    description = "Allow traffic Rules to Provisioners Security Group"

    ingress{

        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {

        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
      Name = "roboshop-provisioners"
    }
  
}