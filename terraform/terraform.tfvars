region              = "us-east-1"
vpc_name            = "main_vpc"
vpc_cidr            = "10.0.0.0/16"
public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"

video_streamer_instance_type = "t3.medium"
web_frontend_instance_type   = "t3.medium"

video_streamer_ami  = "ami-0d016af584f4febe3"
web_frontend_ami    = "ami-05ec1e5f7cfe5ef59"
ssl_certificate_arn = ""


external_key_name = "external-key"
external_key_file = "keys/external_key.pem"
internal_key_name = "internal-key"
internal_key_file = "keys/internal_key.pem"

team_tag = "LMJ"
domain   = "lmj-prod.labs.intuitivelabs.net"

zone = "labs.intuitivelabs.net."
