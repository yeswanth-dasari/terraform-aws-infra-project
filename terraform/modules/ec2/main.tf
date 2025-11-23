resource "aws_security_group" "app_sg" {
  name        = "${var.name}-sg"
  description = "Allow SSH and HTTP"
  vpc_id = var.vpc_id
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = var.tags
}

resource "aws_instance" "app" {
  count = length(var.subnet_ids)
  ami = var.ami
  instance_type = var.instance_type
  subnet_id = var.subnet_ids[count.index]
  vpc_security_group_ids = [aws_security_group.app_sg.id]
  tags = merge(var.tags, { "Name" = "${var.name}-${count.index}" })
  user_data = var.user_data
}

output "instance_ids" {
  value = aws_instance.app[*].id
}