# Use existing VPC
data "aws_vpc" "sm-std-vpc1" {
  filter {
    name   = "tag:Name"
    values = ["sm_std_vpc1"]
  }
}

# Use existing Internet Gateway
data "aws_internet_gateway" "sm-std-igw1" {
  filter {
    name   = "tag:Name"
    values = ["sm_std_igw1"]
  }
}

# Use existing Route Table
data "aws_route_table" "sm-std-pub-rt1" {
  filter {
    name   = "tag:Name"
    values = ["sm_std_pub_rt1"]
  }
}

# create sg
resource "aws_security_group" "sm-k8s-sg" {
  name        = "SM Ks Node SG"
  description = "SM SG for Kubeadm Nodes"
  //vpc_id      = aws_vpc.sm-std-vpc1.id
  vpc_id = data.aws_vpc.sm-std-vpc1.id

  dynamic "ingress" {
    for_each = toset(range(length(var.inbound_from_port)))
    content {
      from_port   = var.inbound_from_port[ingress.key]
      to_port     = var.inbound_to_port[ingress.key]
      protocol    = var.inbound_protocol[ingress.key]
      cidr_blocks = [var.inbound_cidr[ingress.key]]
    }
  }

  dynamic "egress" {
    for_each = toset(range(length(var.outbound_from_port)))
    content {
      from_port   = var.outbound_from_port[egress.key]
      to_port     = var.outbound_to_port[egress.key]
      protocol    = var.outbound_protocol[egress.key]
      cidr_blocks = [var.outbound_cidr[egress.key]]
    }
  }
}


resource "aws_instance" "sm-ec2-ex" {
  count = var.instance_count

  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.sm-k8s-sg.id]

  user_data = <<-EOF
    #cloud-config
    hostname: ${count.index == 0 ? "controlplane" : "node0${count.index}"}
  EOF

tags = {
    Name = count.index == 0 ? "controlplane" : "node0${count.index}"
  }

  subnet_id = element(var.subnet_ids, count.index % length(var.subnet_ids))
}
