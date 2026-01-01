
data "aws_route53_zone" "main" {
  name = var.zone
}

resource "aws_route53_record" "web_frontend" {
  zone_id = data.aws_route53_zone.main.id
  name    = var.domain
  type    = "A"
  ttl     = 60
  records = [aws_instance.web_frontend.public_ip]
}
