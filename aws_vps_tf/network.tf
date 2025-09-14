
resource "aws_route_table" "prod-public-crt" {
    vpc_id =   aws_vpc.prod_vpc.id  

    route {
        // associate subnet can reach everywhere
        cidr_block = "0.0.0.0/0"
        //CRT uses thie IGW to reach aws_internet_gateway
        gateway_id =   aws_internet_gateway.prod_igw.id  
    }
    tags = {
        Name = "prod-public-crt"
    }
}




resource "aws_security_group" "ssh-allowed" {
    vpc_id =   aws_vpc.prod_vpc.id  

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 22
        to_port = 22
        protocol ="tcp"

        //this means, all ips address are allowed to ssh
        // Do not do it in the production
        //put you office or home address in it 
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "ssh-allowed"
    }
}