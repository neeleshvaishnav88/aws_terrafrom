
resource "aws_instance" "web1" {
    ami = data.aws_ami.ubuntu.id
    instance_type = "t3.micro"
     
     # VPC 
     subnet_id = aws_subnet.prod_subnet_public_1.id

     # Security 
     vpc_security_group_ids = [aws_security_group.ssh-allowed.id]

    key_name = aws_key_pair.london-region-key-pair.id

    user_data = <<-EOF
      #!/bin/bash
      apt update -y
      apt install -y nginx
      systemctl enable --now nginx
    EOF
        
# nginx installation
 #   provisioner "file" {
 #       source = "nginx.sh"
 #       destination = "/tmp/nginx.sh"
 #   }
  #  provisioner "remote-exec" {
  #      inline = [
  #          "chmod +x /tmp/nginx.sh",
  #          "sudo /tmp/nginx.sh"
  #      ]
  #  }

    connection {
        user =   var.EC2_USER  
        private_key = file(var.PRIVATE_KEY_PATH)
        host = self.public_ip
    }
    tags = {
        Name = "web1"
    } 
}

 resource "aws_key_pair" "london-region-key-pair" {
    key_name ="london-region"
    public_key = file(var.PUBLIC_KEY_PATH)
 }
