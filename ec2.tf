resource "aws_key_pair" "my_key" {
    key_name = "terra-ki-key"
    public_key = file("terra-ki-key.pub")
  
}

resource "aws_default_vpc" "default" {
  
}

resource "aws_security_group" "my_group" {

    name = "automate-sg"
    description = "this allows inbound and outbound traffic"
    vpc_id = aws_default_vpc.default.id

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "ssh-open"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "http-open"
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
      Name = "automate-sg"
    }
  
}

resource "aws_instance" "my_instance" {
         key_name = aws_key_pair.my_key.key_name
         security_groups = [aws_security_group.my_group.name]
         instance_type = var.ec2_instance_type         
         ami = var.ec2_ami
   
       
         root_block_device {
           volume_size = var.ec2_volume
           volume_type = "gp3"

         }
  
  tags = {
    Name = "sriram-123"
  }
}