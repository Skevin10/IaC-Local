region      = "us-east-1"
project     = "poc"
environment = "prod"

vpc_cidr           = "10.1.0.0/16"
azs                = ["us-east-1a", "us-east-1b"]
public_subnets     = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnets    = ["10.1.11.0/24", "10.1.12.0/24"]
single_nat_gateway = false

allowed_cidr      = "0.0.0.0/0"
alb_port          = 80
app_port          = 8080
health_check_path = "/health"

ami_ssm_parameter = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
instance_type     = "t3.small"
cpu_credits       = "standard"
volume_size       = 8
min_size          = 3
max_size          = 6
desired_capacity  = 3
