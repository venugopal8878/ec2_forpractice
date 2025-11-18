resource "aws_instance" "ec2" {
       ami = data.aws_ami.ami_id.id
       instance_type=var.instance_name
       vpc_security_group_ids =[aws_security_group.venu.id]

       tags = {

         Name = var.name
       }

}

resource "aws_security_group" "venu"{
    name= var.security_group_name
    description= "aloow all"

    egress {

     from_port = 0
     to_port = 0
     protocol = "-1"
     cidr_blocks = ["0.0.0.0/0"]
     ipv6_cidr_blocks = ["::/0"]

    }

    dynamic "ingress" {
            for_each = var.allowed_ports
            content {
        from_port= ingress.value
        to_port = ingress.value
        protocol= "tcp"
        cidr_blocks =["0.0.0.0/0"]
        ipv6_cidr_blocks =["::/0"]
            }
    }

    tags ={
        Name = var.name
    }
}
