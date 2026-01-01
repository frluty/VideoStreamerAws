
resource "aws_security_group" "web_frontend_sg" {
  name        = "web_frontend_sg"
  description = "Security group for Web Frontend (HTTPS, RTMP, SSH)"
  vpc_id      = aws_vpc.main.id

  # HTTPS pour accès utilisateur
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTPS from anywhere"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP from anywhere"
  }

  # RTMP pour recevoir le flux du Video Streamer (depuis le subnet privé)
  ingress {
    from_port   = 1935
    to_port     = 1935
    protocol    = "tcp"
    cidr_blocks = [var.private_subnet_cidr]
    description = "Allow RTMP from private subnet"
  }

  # SSH pour administration
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH from anywhere"
  }

  ingress {
    from_port   = 3128
    to_port     = 3128
    protocol    = "tcp"
    cidr_blocks = [var.private_subnet_cidr] # subnet privé
    description = "Allow proxy from video_streamer"
  }

  # Sortie libre
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }

  tags = {
    Name = "web_frontend_sg"
    team = var.team_tag
  }
}

#Video Streamer

resource "aws_security_group" "video_streamer_sg" {
  name        = "video_streamer_sg"
  description = "Security group for Video Streamer (SSH only, no inbound RTMP needed)"
  vpc_id      = aws_vpc.main.id

  # SSH pour administration
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.public_subnet_cidr]
    description = "Allow SSH from  front end"
  }

  egress {
    from_port   = 1935
    to_port     = 1935
    protocol    = "tcp"
    cidr_blocks = [var.public_subnet_cidr]
    description = "streaming to frontend"
  }

  egress {
    from_port   = 3128
    to_port     = 3128
    protocol    = "tcp"
    cidr_blocks = [var.public_subnet_cidr]
    description = "Allow to front end"
  }

  tags = {
    Name = "video_streamer_sg"
    team = var.team_tag
  }
}
