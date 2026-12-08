
module "vpc" {
  source = "git::https://github.com/bubbly17/terraform-aws-modules.git//modules/vpc?ref=v1.1.0"

  project_name = var.project_name

  vpc_cidr = "10.20.0.0/16"

  public_subnet_cidrs = [
    "10.20.1.0/24",
    "10.20.2.0/24"
  ]

  private_subnet_cidrs = [
    "10.20.11.0/24",
    "10.20.12.0/24"
  ]

  availability_zones = [
    "ap-south-1a",
    "ap-south-1b"
  ]

  enable_nat_gateway = false
}

# Security Group for Application Load Balancer
module "alb_security_group" {
  source = "git::https://github.com/bubbly17/terraform-aws-modules.git//modules/security-group?ref=v1.1.0"

  name        = "${var.project_name}-alb-sg"
  description = "Allow HTTP and HTTPS traffic to the Application Load Balancer"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow HTTP from internet"
    },
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow HTTPS from internet"
    }
  ]

  egress_rules = [
    {
      from_port   = 8080
      to_port     = 8080
      protocol    = "tcp"
      cidr_blocks = ["10.20.1.0/24"]
      description = "Allow traffic to Java application servers"
    }
  ]
}

# Security Group for Java Application Servers
module "app_security_group" {
  source = "git::https://github.com/bubbly17/terraform-aws-modules.git//modules/security-group?ref=v1.1.0"

  name        = "${var.project_name}-app-sg"
  description = "Allow Java application traffic only from ALB"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      from_port         = 8080
      to_port           = 8080
      protocol          = "tcp"
      security_group_id = module.alb_security_group.security_group_id
      description       = "Allow Java application traffic from ALB"
    }
  ]

  egress_rules = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow outbound traffic"
    }
  ]
}

# Amazon ECR Repository for Java Docker Image
module "ecr" {
  source = "git::https://github.com/bubbly17/terraform-aws-modules.git//modules/ecr?ref=v1.2.0"

  repository_name = "${var.project_name}-java-app"
}

# Java Application EC2 Server
module "app_server" {
  source = "git::https://github.com/bubbly17/terraform-aws-modules.git//modules/ec2?ref=v1.0.0"

  name          = "${var.project_name}-app-server"
  ami_id        = "ami-09f2a499503f06242"
  instance_type = "t3.micro"

  subnet_id = module.vpc.public_subnet_ids[0]

  security_group_ids = [
    module.app_security_group.security_group_id
  ]

  associate_public_ip_address = true

  iam_instance_profile = aws_iam_instance_profile.app_server.name
}