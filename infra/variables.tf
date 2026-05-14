variable "aws_region" {
  type        = string
  description = "AWS region for the VPN exit node."
}

variable "route53_zone_id" {
  type        = string
  description = "Route53 hosted zone id for root_domain."
}

variable "root_domain" {
  type        = string
  description = "Root domain already hosted in Route53."
}

variable "subdomain" {
  type        = string
  description = "Subdomain under root_domain for the VPN endpoint."
  default     = "vpn"
}

variable "instance_type" {
  type        = string
  description = "ARM EC2 instance size."
  default     = "t4g.nano"

  validation {
    condition     = contains(["t4g.nano", "t4g.micro"], var.instance_type)
    error_message = "Use t4g.nano or t4g.micro for this scaffold."
  }
}

variable "acme_email" {
  type        = string
  description = "Email used by Hysteria2 ACME certificate issuance."
}

variable "hysteria_password" {
  type        = string
  description = "Stable Hysteria2 auth password. Pass via TF_VAR_hysteria_password."
  sensitive   = true

  validation {
    condition     = length(var.hysteria_password) >= 24 && can(regex("^[A-Za-z0-9._~-]+$", var.hysteria_password))
    error_message = "Use at least 24 URI-safe characters: A-Z, a-z, 0-9, dot, underscore, tilde, or hyphen."
  }
}

variable "masquerade_url" {
  type        = string
  description = "Public HTTPS site Hysteria2 proxies for masquerade responses."
  default     = "https://www.apple.com/"
}

