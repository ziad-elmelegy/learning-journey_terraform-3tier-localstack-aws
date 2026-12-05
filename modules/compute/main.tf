# Tier 1: Edge / Web Server (Public Subnet)
resource "aws_instance" "web_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.public_subnet_ids[0]
  vpc_security_group_ids = [var.alb_sg_id]

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl start nginx
              systemctl enable nginx
              echo "<h1>3-Tier Edge Web Server - ${var.vpc_name}</h1>" > /var/www/html/index.html
              EOF

  tags = merge(
    var.common_tags,
    {
      Name = "${var.vpc_name}-web-server"
      Tier = "Public-Web"
    }
  )
}

# Tier 2: Application Servers (Private App Subnets)
resource "aws_instance" "app_server" {
  count                  = length(var.private_app_subnet_ids)
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_app_subnet_ids[count.index]
  vpc_security_group_ids = [var.app_sg_id]

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl start nginx
              systemctl enable nginx
              echo "<h1>3-Tier App Server ${count.index + 1} - ${var.vpc_name}</h1>" > /var/www/html/index.html
              EOF

  tags = merge(
    var.common_tags,
    {
      Name = "${var.vpc_name}-app-server-${count.index + 1}"
      Tier = "Private-App"
    }
  )
}

# Tier 3: Database Tier Server (Private DB Subnet)
resource "aws_instance" "db_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_db_subnet_ids[0]
  vpc_security_group_ids = [var.db_sg_id]

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              DEBIAN_FRONTEND=noninteractive apt-get install -y mysql-server
              systemctl start mysql
              systemctl enable mysql
              EOF

  tags = merge(
    var.common_tags,
    {
      Name = "${var.vpc_name}-db-server"
      Tier = "Private-DB"
    }
  )
}