resource "aws_key_pair" "kp" {
  key_name   = "${var.name}-key"
  public_key = file(var.public_key_path)
}

resource "aws_security_group" "sg" {
  name   = "web-server-sg"
  vpc_id = aws_vpc.vpc.id

  ingress { 
    from_port = 80 
    to_port = 80 
    protocol = "tcp" 
    cidr_blocks = ["0.0.0.0/0"] 
    }
  ingress { 
    from_port = 22 
    to_port = 22 
    protocol = "tcp" 
    cidr_blocks = [var.my_ip] 
    }
  egress  { 
    from_port = 0  
    to_port = 0  
    protocol = "-1" 
    cidr_blocks = ["0.0.0.0/0"] 
    }
}
