resource "tls_private_key" "external" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "external_key" {
  key_name   = var.external_key_name
  public_key = tls_private_key.external.public_key_openssh

  tags = {
    Name = var.external_key_name
    team = var.team_tag
  }
}

resource "local_file" "external_private_key" {
  content         = tls_private_key.external.private_key_pem
  filename        = var.external_key_file
  file_permission = "0400"
}

resource "tls_private_key" "internal" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "internal_key" {
  key_name   = var.internal_key_name
  public_key = tls_private_key.internal.public_key_openssh

  tags = {
    Name = var.internal_key_name
    team = var.team_tag
  }
}

resource "local_file" "internal_private_key" {
  content         = tls_private_key.internal.private_key_pem
  filename        = var.internal_key_file
  file_permission = "0400"
}
