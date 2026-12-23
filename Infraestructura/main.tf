module "networking" {
  source = "../Networking"
  name   = local.name
}

module "seguridad" {
  source = "../Seguridad"
  name   = local.name
  vpc_id = module.networking.vpc_id
}

# Ultima Amazon Linux 2023
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "app" {
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = "t3.micro"
  subnet_id              = module.networking.subnet_id
  vpc_security_group_ids = [module.seguridad.security_group_id]

  # Evita cargos por CPU extra en t3
  credit_specification {
    cpu_credits = "standard"
  }

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  metadata_options {
    http_tokens = "required"
  }

  # App de prueba: servidor web de Python en el puerto 80
  user_data = <<-EOT
    #!/bin/bash
    mkdir -p /opt/app
    echo "Hola desde EC2" > /opt/app/index.html
    cat > /etc/systemd/system/app.service <<'UNIT'
    [Service]
    ExecStart=/usr/bin/python3 -m http.server 80 --directory /opt/app
    Restart=always
    [Install]
    WantedBy=multi-user.target
    UNIT
    systemctl enable --now app
  EOT

  user_data_replace_on_change = true

  lifecycle {
    ignore_changes = [ami]
  }

  tags = { Name = "${local.name}-ec2" }
}
