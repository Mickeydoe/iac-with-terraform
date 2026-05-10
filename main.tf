resource "aws_instance" "example" {
  ami                         = "ami-0eb38b817b93460ac"
  instance_type               = "t3.micro"
  subnet_id                   = "subnet-086e70be7a8a43598"
  associate_public_ip_address = true

  vpc_security_group_ids = ["sg-08c37f488b4e091b6"]

  user_data = <<-EOF
    #!/bin/bash

    yum update -y
    yum install -y httpd

    systemctl start httpd
    systemctl enable httpd

    echo "<h1>Hello from Amazon Linux EC2 Instance</h1>" > /var/www/html/index.html
  EOF

  tags = {
    Name = "SimpleWebServer"
  }
}
