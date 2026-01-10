resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory/hosts.ini"

  content = <<-EOT
[web]
${module.ec2.public_ip} ansible_user=ubuntu ansible_ssh_private_key_file=${var.ansible_private_key_path}
EOT
}
