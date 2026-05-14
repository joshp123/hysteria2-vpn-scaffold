output "domain" {
  description = "VPN hostname."
  value       = local.fqdn
}

output "public_ip" {
  description = "EC2 public IPv4 address."
  value       = aws_instance.vpn.public_ip
}

output "hysteria2_uri" {
  description = "Hysteria2 share URI for Hiddify and other clients."
  value       = "hysteria2://${var.hysteria_password}@${local.fqdn}:443/?sni=${local.fqdn}#hysteria2-vpn"
  sensitive   = true
}

