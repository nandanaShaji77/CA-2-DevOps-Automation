variable "region"   {
     default = "us-east-1" 
}
variable "vpc_cidr"      { 
    default = "10.0.0.0/16" 
    }
variable "instance_type" { 
    default = "t3.micro" 
    }
variable "public_key_path" { 
    default = "~/.ssh/id_rsa.pub" 
    }
variable "my_ip" { 
    default = "0.0.0.0/0" 
}
variable "name" { 
    default = "jupiternandana"
    }


# data "aws_ami" "al2" {
#   owners = ["amazon"]
#   most_recent = true
#   filter {
#     name   = "name"
#     values = ["amzn2-ami-hvm-2.0.*-x86_64-gp2"]
#   }
# }

# resource "aws_instance" "web" {
#   ami                    = data.aws_ami.al2.id
#   instance_type          = var.instance_type
#   subnet_id              = aws_subnet.public.id
#   vpc_security_group_ids = [aws_security_group.sg.id]
#   key_name               = aws_key_pair.kp.key_name

#   user_data = <<EOF
# #!/bin/bash
# yum update -y
# amazon-linux-extras install nginx1 -y || yum install nginx -y
# systemctl start nginx
# systemctl enable nginx
# echo "<h1>Project Genesis SUCCESS! Deployed by ${var.name}</h1>" > /usr/share/nginx/html/index.html
# EOF
# }


# output "web_url" {
#   value = "http://${aws_instance.web.public_ip}"
# }
