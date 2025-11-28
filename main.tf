provider "aws" {
  region = var.aws_region
}

# --- 1. SECURE S3 BUCKET ---
# CIS Benchmark: Ensure S3 Bucket has Block Public Access enabled
resource "aws_s3_bucket" "secure_data" {
  bucket_prefix = "${var.project_name}-data-"
  
  tags = {
    Name        = "${var.project_name}-bucket"
    Environment = "DevSecOps-Lab"
  }
}

# CIS Benchmark: Ensure S3 Bucket is Encrypted at rest
resource "aws_s3_bucket_server_side_encryption_configuration" "encrypt" {
  bucket = aws_s3_bucket.secure_data.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# CIS Benchmark: Block all public access
resource "aws_s3_bucket_public_access_block" "block_public" {
  bucket = aws_s3_bucket.secure_data.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# --- 2. SECURE SECURITY GROUP ---
resource "aws_security_group" "web_sg" {
  name        = "${var.project_name}-sg"
  description = "Security Group dengan aturan SSH terbatas"

  # CIS Benchmark: Ensure no security groups allow ingress from 0.0.0.0/0 to port 22
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr] # Menggunakan variabel, bukan hardcoded 0.0.0.0/0
    description = "SSH access from trusted admin IP only"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }
}

# --- 3. SECURE EC2 INSTANCE ---
resource "aws_instance" "web_server" {
  ami           = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS (Update sesuai Region us-east-1)
  instance_type = "t2.micro"
  
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  # CIS Benchmark: Ensure that EC2 root Block Device is encrypted
  root_block_device {
    encrypted   = true
    volume_size = 8
  }

  # CIS Benchmark: Ensure Instance Metadata Service Version 2 (IMDSv2) is enabled
  # (Mencegah serangan SSRF)
  metadata_options {
    http_tokens   = "required"
    http_endpoint = "enabled"
  }

  tags = {
    Name = "${var.project_name}-instance"
  }
}