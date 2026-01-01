variable "region" {
  type = string
}

variable "vpc_name" {
  type = string
}
variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidr" {
  type = string
}

variable "private_subnet_cidr" {
  type = string
}

variable "video_streamer_instance_type" {
  type = string
}

variable "web_frontend_instance_type" {
  type = string
}

variable "video_streamer_ami" {
  type = string
}

variable "web_frontend_ami" {
  type = string
}

variable "ssl_certificate_arn" {
  type = string
}

variable "team_tag" {
  type = string
}
variable "external_key_name" {
  type        = string
  description = "Nom de la clé externe (AWS)"
}

variable "external_key_file" {
  type        = string
  description = "Chemin du fichier PEM pour la clé externe"
}

variable "internal_key_name" {
  type        = string
  description = "Nom de la clé interne (AWS)"
}

variable "internal_key_file" {
  type        = string
  description = "Chemin du fichier PEM pour la clé interne"
}

variable "domain" {
  description = ""
  type        = string
}

variable "zone" {
  description = ""
  type        = string
}
