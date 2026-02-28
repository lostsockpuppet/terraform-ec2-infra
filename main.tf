resource "aws_instance" "public" {
  ami                         = "ami-0ac0e4288aa341886"
  instance_type               = "t3.micro"
  subnet_id                   = "subnet-07613369be510e0d0"
  associate_public_ip_address = true
  key_name                    = "ian-terraform-key"
  vpc_security_group_ids      = [aws_security_group.allow_ssh.id]

  tags = {
    Name = "ian-ec2"
  }
}

resource "aws_security_group" "allow_ssh" {
  name        = "ian-terraform-security-group"
  description = "Allow SSH inbound"
  vpc_id      = "vpc-024ab25ff63a3d405"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_ipv4" {
  security_group_id = aws_security_group.allow_ssh.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}