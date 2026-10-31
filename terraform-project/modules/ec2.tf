# key-pair

resource "aws_key_pair" "dev_ssh_key" {
  key_name   = "${var.environment}_key"
  public_key = file("dev_ec2.pub")
}

# vpc & security group

resource "aws_default_vpc" "default" {

}


resource "aws_security_group" "dev_sg" {
  name        = "${var.environment}_sg"
  description = "Security group for dev EC2 instance"
  vpc_id      =  aws_default_vpc.default.id

  # inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP access from anywhere"
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTPS access from anywhere"
  }

  # outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }
}

# ec2 instance

resource "aws_instance" "dev_server" {

  depends_on = [aws_security_group.dev_sg, aws_key_pair.dev_ssh_key]

  for_each = { app = "t2.micro", web = "t3.micro"}
  ami                    = var.ami_id
  instance_type          = each.value
  key_name               = aws_key_pair.dev_ssh_key.key_name
  vpc_security_group_ids = [aws_security_group.dev_sg.id]
  user_data              = file("nginx_install.sh")

  tags = {
    Name = each.key
  }
}






