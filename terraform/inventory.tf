resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/templates/inventory.tpl", {
    web_frontend_public_ip    = aws_instance.web_frontend.public_ip
    web_frontend_private_ip   = aws_instance.web_frontend.private_ip
    video_streamer_private_ip = aws_instance.video_streamer.private_ip
    domain                    = var.domain
    external_key              = var.external_key_file
    internal_key              = var.internal_key_file
  })
  filename = "${path.module}/../ansible/inventory.ini"
}
