# Secure Cloud Infrastructure Deployment (IaC) with Automated Compliance Scanning

## Overview
Project ini mendemonstrasikan penerapan prinsip **DevSecOps** dalam melakukan deployment infrastruktur cloud di AWS. Menggunakan **Terraform** sebagai Infrastructure as Code (IaC) dan **Checkov** sebagai alat Static Application Security Testing (SAST) untuk memastikan kepatuhan terhadap standar keamanan internasional (**CIS AWS Foundations Benchmark**).

## Tech Stack
- **Cloud Provider:** AWS (EC2, S3, VPC, Security Groups)
- **IaC:** Terraform
- **Security & Compliance:** Checkov, CIS Benchmark Standards
- **Automation:** Python

## Security Features Implemented
Infrastruktur ini telah melalui proses *hardening* untuk memitigasi risiko keamanan umum:

1.  **S3 Data Protection:**
    * Enkripsi *Server-Side* (AES-256) diaktifkan secara default.
    * *Public Access Block* diaktifkan sepenuhnya untuk mencegah kebocoran data.
2.  **Network Security:**
    * Security Group dikonfigurasi dengan prinsip *Least Privilege*.
    * SSH Port (22) dibatasi hanya untuk IP Administrator terpercaya (Tidak ada akses 0.0.0.0/0).
3.  **Compute Security (EC2):**
    * Enkripsi EBS Volume (Root) diaktifkan.
    * **IMDSv2 (Instance Metadata Service Version 2)** diwajibkan untuk mencegah serangan SSRF (*Server-Side Request Forgery*).

## How to Run

### 1. Prerequisites
* Terraform installed
* Python 3 & `pip` installed
* AWS CLI configured (`aws configure`)

### 2. Install Dependencies
```bash
pip install checkov
```
### 3. Run Security Scan (SAST)
```bash
python scanner.py
```
### 4. Deploy Infrastructure
```bash
terraform init
terraform plan
terraform apply
```
### 5. Cleanup
```bash
terraform destroy
```
