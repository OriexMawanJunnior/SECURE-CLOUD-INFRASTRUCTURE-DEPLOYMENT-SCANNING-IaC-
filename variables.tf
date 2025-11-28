variable "aws_region" {
  description = "AWS Region untuk deployment"
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nama project untuk tagging"
  default     = "secure-cloud-iac"
}

variable "allowed_ssh_cidr" {
  description = "IP Address yang diizinkan untuk SSH (Ganti dengan IP Publik Anda/32)"
  # Contoh aman: "203.0.113.5/32" (Jangan gunakan 0.0.0.0/0 untuk Production)
  default     = "0.0.0.0/0" 
}