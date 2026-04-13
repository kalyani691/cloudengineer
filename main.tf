provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "hello_server" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 (update if needed)
  instance_type = "t2.micro"

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install python3 git -y
              git clone https://github.com/YOUR_USERNAME/hello-world-aws.git
              cd hello-world-aws
              nohup python3 app.py &
              EOF

  tags = {
    Name = "HelloWorldServer"
  }
}

resource "aws_security_group" "allow_http" {
  name = "allow_http"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
