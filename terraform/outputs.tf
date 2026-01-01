output "web_frontend_public_ip" {
  description = "IP publique du Web Frontend"
  value       = aws_instance.web_frontend.public_ip
}

output "web_frontend_private_ip" {
  description = "IP privée du Web Frontend"
  value       = aws_instance.web_frontend.private_ip
}

output "video_streamer_private_ip" {
  description = "IP privée du Video Streamer"
  value       = aws_instance.video_streamer.private_ip
}

output "web_frontend_sg_id" {
  description = "ID du Security Group du Web Frontend"
  value       = aws_security_group.web_frontend_sg.id
}

output "vpc_id" {
  description = "ID du VPC principal"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID du subnet public"
  value       = aws_subnet.public.id
}

output "domain" {
  value = var.domain
}