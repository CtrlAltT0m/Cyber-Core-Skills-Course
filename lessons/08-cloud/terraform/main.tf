# =====================================================================
#  Cyber Core Skills Course - Lesson 8
#  Windows domain lab in AWS: 1 x Domain Controller + n x clients
#  Terraform builds the infrastructure, Ansible (../ansible) builds the domain.
# =====================================================================

terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = var.project
      ManagedBy = "terraform"
    }
  }
}

# ---------------------------------------------------------------------
# Latest Windows Server 2022 AMI (no hard-coded, region-specific AMI IDs)
# ---------------------------------------------------------------------
data "aws_ami" "windows_2022" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["Windows_Server-2022-English-Full-Base-*"]
  }
}

data "aws_availability_zones" "available" {
  state = "available"
}

# ---------------------------------------------------------------------
# Network
# ---------------------------------------------------------------------
resource "aws_vpc" "lab" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = { Name = "${var.project}-vpc" }
}

resource "aws_internet_gateway" "lab" {
  vpc_id = aws_vpc.lab.id
  tags   = { Name = "${var.project}-igw" }
}

resource "aws_subnet" "lab" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = var.subnet_cidr
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = { Name = "${var.project}-subnet" }
}

resource "aws_route_table" "lab" {
  vpc_id = aws_vpc.lab.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.lab.id
  }

  tags = { Name = "${var.project}-rt" }
}

resource "aws_route_table_association" "lab" {
  subnet_id      = aws_subnet.lab.id
  route_table_id = aws_route_table.lab.id
}

# ---------------------------------------------------------------------
# Security group: management only from YOUR IP, everything inside the VPC
# ---------------------------------------------------------------------
resource "aws_security_group" "lab" {
  name        = "${var.project}-sg"
  description = "AD lab: RDP and WinRM from admin IP, all traffic inside the VPC"
  vpc_id      = aws_vpc.lab.id

  ingress {
    description = "RDP from admin IP"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description = "WinRM over HTTPS from admin IP (Ansible)"
    from_port   = 5986
    to_port     = 5986
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description = "All traffic between lab hosts (AD, DNS, Kerberos, SMB...)"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    description = "Outbound for Windows Update"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project}-sg" }
}

# ---------------------------------------------------------------------
# Instances
# ---------------------------------------------------------------------
locals {
  # Bootstrap: set the Administrator password and enable WinRM over HTTPS
  user_data = templatefile("${path.module}/winrm_bootstrap.ps1.tftpl", {
    admin_password = var.admin_password
  })
}

resource "aws_instance" "dc" {
  ami                    = data.aws_ami.windows_2022.id
  instance_type          = var.dc_instance_type
  subnet_id              = aws_subnet.lab.id
  vpc_security_group_ids = [aws_security_group.lab.id]
  private_ip             = cidrhost(var.subnet_cidr, 10) # fixed IP: clients use it for DNS
  user_data              = local.user_data

  metadata_options {
    http_tokens = "required" # IMDSv2 only
  }

  root_block_device {
    volume_size = 50
    encrypted   = true
  }

  tags = { Name = "${var.project}-dc01", Role = "dc" }
}

resource "aws_instance" "client" {
  count = var.client_count

  ami                    = data.aws_ami.windows_2022.id
  instance_type          = var.client_instance_type
  subnet_id              = aws_subnet.lab.id
  vpc_security_group_ids = [aws_security_group.lab.id]
  user_data              = local.user_data

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    volume_size = 40
    encrypted   = true
  }

  tags = { Name = "${var.project}-client${count.index}", Role = "client" }
}

# ---------------------------------------------------------------------
# Hand over to Ansible: write the inventory file automatically
# ---------------------------------------------------------------------
resource "local_file" "ansible_inventory" {
  filename        = "${path.module}/inventory.ini"
  file_permission = "0644"
  content = templatefile("${path.module}/inventory.ini.tftpl", {
    dc_public_ip       = aws_instance.dc.public_ip
    dc_private_ip      = aws_instance.dc.private_ip
    client_public_ips  = aws_instance.client[*].public_ip
    client_private_ips = aws_instance.client[*].private_ip
  })
}
