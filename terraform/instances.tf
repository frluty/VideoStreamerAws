data "aws_iam_instance_profile" "r53_devops_profile" {
  name = "r53-devops"
}

resource "aws_instance" "web_frontend" {
  ami                         = var.web_frontend_ami
  instance_type               = var.web_frontend_instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.web_frontend_sg.id]
  key_name                    = aws_key_pair.external_key.key_name
  iam_instance_profile        = data.aws_iam_instance_profile.r53_devops_profile.name
  associate_public_ip_address = true
  tags = {
    Name = "web_frontend"
    team = var.team_tag
  }
}

resource "aws_instance" "video_streamer" {
  ami                         = var.video_streamer_ami
  instance_type               = var.video_streamer_instance_type
  subnet_id                   = aws_subnet.private.id
  vpc_security_group_ids      = [aws_security_group.video_streamer_sg.id]
  key_name                    = aws_key_pair.internal_key.key_name
  associate_public_ip_address = false
  tags = {
    Name = "video_streamer"
    team = var.team_tag
  }
}
