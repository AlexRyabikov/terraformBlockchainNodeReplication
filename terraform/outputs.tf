output "node_public_ips" {
  value       = [for s in hcloud_server.node : s.ipv4_address]
  description = "Public IPv4 addresses of created VMs."
}

output "inventory_file" {
  value       = local_file.ansible_inventory.filename
  description = "Generated Ansible inventory path."
}
