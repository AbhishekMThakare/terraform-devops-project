# ------------------------------
# Monitoring Server EC2 Instance
# ------------------------------
resource "aws_instance" "monitoring_server" {
  ami                         = "ami-0f58b397bc5c1f2e8"  # Ubuntu 22.04 LTS ap-south-1
  instance_type               = "t2.medium"
  key_name                    = "myKey"
  subnet_id                   = aws_subnet.main_subnet.id
  vpc_security_group_ids      = [aws_security_group.project_sg.id]
  associate_public_ip_address = true
  user_data                   = file("./monitoring-resource.sh")

  tags = {
    Name = "monitoring-server"
  }

  root_block_device {
    volume_size = 20
  }
}

# ------------------------------
# Outputs
# ------------------------------
output "monitoring_server_public_ip" {
  value = aws_instance.monitoring_server.public_ip
}

output "monitoring_server_private_ip" {
  value = aws_instance.monitoring_server.private_ip
}