output "alb_sg_id" {
  description = "Security group del ALB"
  value       = aws_security_group.alb.id
}

output "app_sg_id" {
  description = "Security group de las instancias"
  value       = aws_security_group.app.id
}

output "instance_profile_name" {
  description = "Instance profile con permisos de SSM"
  value       = aws_iam_instance_profile.app.name
  depends_on  = [aws_iam_role_policy_attachment.ssm]
}
