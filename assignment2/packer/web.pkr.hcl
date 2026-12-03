packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = ">= 1.2.0"
    }
  }
}

source "amazon-ebs" "web" {
  region        = "us-east-1"
  instance_type = "t3.micro"
  ssh_username  = "ec2-user"
  ami_name      = "assignment2-golden-{{timestamp}}"

  # Limit the builder's temporary SSH rule to your own IP, not 0.0.0.0/0.
  ssh_interface                         = "private_ip"
  temporary_security_group_source_cidrs = ["172.31.25.139/32"]

  source_ami_filter {
    filters = {
      name                = "al2023-ami-2023.*-x86_64"
      virtualization-type = "hvm"
      root-device-type    = "ebs"
    }
    owners      = ["amazon"]
    most_recent = true
  }

  tags = { Project = "assignment2" }
}

build {
  sources = ["source.amazon-ebs.web"]
  provisioner "shell" {
    inline = [
      "sudo dnf install -y nginx",
      "echo '<h1>Assignment 2</h1><p>Golden AMI</p>' | sudo tee /usr/share/nginx/html/index.html",
      "sudo systemctl enable nginx"
    ]
  }
}
