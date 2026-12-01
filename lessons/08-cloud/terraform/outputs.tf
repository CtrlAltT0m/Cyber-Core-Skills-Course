output "dc_public_ip" {
  description = "RDP / WinRM address of the Domain Controller"
  value       = aws_instance.dc.public_ip
}

output "dc_private_ip" {
  description = "Private IP of the DC (DNS server for the domain)"
  value       = aws_instance.dc.private_ip
}

output "client_public_ips" {
  description = "RDP / WinRM addresses of the clients"
  value       = aws_instance.client[*].public_ip
}

output "next_step" {
  description = "What to run next"
  value       = "cd ../ansible && ansible-playbook -i ../terraform/inventory.ini site.yml --ask-vault-pass"
}
