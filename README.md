# 🚀 AWS Production-Ready Networking Architecture

This project demonstrates a **highly available, secure, and scalable AWS networking architecture** built with **Terraform**. The design follows AWS best practices for **resiliency, security, and cost-optimization**.

---

## 📐 Architecture Overview

<img width="1706" height="881" alt="Ekran Resmi 2025-08-20 16 28 21" src="https://github.com/user-attachments/assets/7aef4f4c-1d68-4056-bbdb-a9632529ed0b" />

### Key Components

- **Amazon VPC**
  - Multi-AZ design (Availability Zone 1 & 2)
  - Public & Private subnets with dedicated route tables
  - NAT Gateway for controlled outbound internet access

- **Networking & Security**
  - Internet Gateway for inbound traffic
  - AWS Transit Gateway for multi-VPC & hybrid connectivity
  - VPC Endpoints (S3, DynamoDB, API Gateway) for **private access without using public internet**
  - Site-to-Site VPN + AWS Direct Connect for hybrid failover

- **Load Balancing & Scaling**
  - Application Load Balancer (ALB)
  - Auto Scaling Group for EC2 instances

- **Databases**
  - Amazon RDS (multi-AZ with standby)
  - Amazon DynamoDB (NoSQL, global scale)

- **Compute**
  - EC2 instances in private subnets
  - AWS Lambda integrated with API Gateway

- **Content Delivery**
  - Amazon CloudFront (CDN)
  - Amazon Route 53 (DNS with health checks & routing policies)

---

## 🛡️ Security Best Practices

- Private subnets for application & database layers
- Security Groups with least-privilege rules
- NAT Gateway instead of exposing private resources
- VPC Endpoints to avoid public internet traffic
- Redundant Site-to-Site VPN for Direct Connect failover

---

## ⚙️ Terraform Structure

```
.
├── main.tf
├── variables.tf
├── outputs.tf
├── vpc.tf
├── subnets.tf
├── route_tables.tf
├── security_groups.tf
├── ec2.tf
├── rds.tf
├── endpoints.tf
├── transit_gateway.tf
└── README.md
```

---

## 📦 Outputs

After deployment, Terraform will provide:
- VPC ID
- Subnet IDs (public & private)
- ALB DNS Name
- RDS Endpoint
- VPC Endpoint DNS entries

---

## 🔒 Prerequisites

- Terraform >= 1.5
- AWS CLI configured (`aws configure`)
- An existing key pair in AWS for EC2 access

---

## 🚀 Deployment

```bash
# Initialize Terraform
terraform init

# Validate
terraform validate

# Plan
terraform plan

# Apply
terraform apply -auto-approve
```

---

## 🌍 Use Cases

- Enterprise-grade AWS Networking for production workloads
- Hybrid cloud setups (AWS + On-Premises)
- Secure microservices with VPC Endpoints
- High-availability web applications

---

## 📌 Notes

- This architecture is built in us-east-1, but you can change the region in variables.tf
- Security groups, subnet CIDRs, and RDS engine type can be customized

---

## 🤝 Contributing

Pull requests are welcome! For major changes, please open an issue first to discuss what you would like to change.

---

## 📜 License

MIT License – feel free to use, modify, and distribute.
---


## 👨‍💻 Author

**Hasan Adnan**

- 📧 Email: [hassanmoaid44@gmail.com]
- 💼 LinkedIn: [www.linkedin.com/in/hasan-adnan-6091292bb]
- 🐙 GitHub: [https://github.com/hasan4adnan]
