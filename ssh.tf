# Auto-generated RSA 4096 SSH Key Pair (Azure VM requires RSA)
resource "tls_private_key" "vm_ssh" {
  count     = var.use_generated_ssh_key ? 1 : 0
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Save private key locally for SSH access
resource "local_sensitive_file" "vm_private_key" {
  count           = var.use_generated_ssh_key ? 1 : 0
  content         = tls_private_key.vm_ssh[0].private_key_pem
  filename        = "${path.module}/${var.vm_name}-key.pem"
  file_permission = "0600"
}
