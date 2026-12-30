locals {
  name          = "${var.project}-${var.environment}"
  instance_tags = merge(local.tags, { Name = "${local.name}-app" })
  user_data = templatefile("${path.module}/user_data.sh", {
    app_port = var.app_port
  })
  tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}
