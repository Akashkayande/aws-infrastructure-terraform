# 🚀 Production-Grade AWS Infrastructure using Terraform (IaC)

## 📌 Project Overview

This project demonstrates how to **design, build, and manage a real-world, production-level AWS infrastructure using Terraform** following **industry best practices**.

---

## 🧠 Project Implementation Strategy

This project is implemented in **two clear phases** to show **depth of understanding**:

### 🔹 Phase 1: Terraform Resource Blocks (Monolithic)

* Infrastructure created using **direct Terraform resources**
* Helps understand:

  * Resource dependencies
  * AWS internals
  * Terraform lifecycle & state behavior

### 🔹 Phase 2: Terraform Modules (Production-Ready)

* Same infrastructure rebuilt using **custom Terraform modules**
* Each module follows:

  * `main.tf`
  * `variables.tf`
  * `outputs.tf`

* Enables:

  * Code reusability
  * Clean architecture
  * Multi-environment deployments

The project supports **multi-environment deployments** (`dev`, `stage`, `prod`) with **remote backend**, **security best practices**, **monitoring**, and **alerting**.

---
# ☁️ AWS Resources Created Using Terraform
---
## 🌐 Networking & VPC

* 🟦 **VPC**
* 🌍 **Internet Gateway (IGW)**
* 🔀 **NAT Gateway**
* 🧱 **Public Subnets (Multi-AZ)**
* 🔒 **Private Subnets (Multi-AZ)**
* 🗄️ **Database Subnets**
* 📍 **Route Tables**
* 🔗 **Route Table Associations**

---

## ⚖️ Load Balancing & Traffic Management

* 🎯 **Application Load Balancer (ALB)**
* 🎧 **ALB Listeners (HTTP/HTTPS)**
* 📋 **Target Groups**
* ❤️ **Health Checks**

---

## 🖥️ Compute & Scaling

* 💻 **EC2 Instances**
* 📈 **Auto Scaling Group (ASG)**
* ⚙️ **Launch Template**
* 🔄 **Auto Scaling Policies**

---

## ☸️ Containers & Kubernetes

* 🚢 **Amazon EKS Cluster**
* 🧩 **EKS Managed Node Groups**
* 🆔 **IRSA (IAM Roles for Service Accounts)**
* 📦 **Amazon ECR Repositories**
* 🔍 **Image Scanning**
* ♻️ **Lifecycle Policies**

---

## 🗄️ Database & Storage

* 🛢️ **Amazon RDS (PostgreSQL)**
* 💾 **Automated Backups**
* 🪣 **Amazon S3 Buckets**

  * Terraform State Storage
  * Logs / Artifacts

---

## 🔐 Security & Identity

* 🛡️ **Security Groups**
* 🧑‍✈️ **IAM Roles**
* 📜 **IAM Policies**
* 🪪 **IAM Instance Profiles**
* 🔑 **AWS Secrets Manager**
* 🚫 **Least Privilege Access Model**

---

## 📊 Monitoring, Logging & Alerts

* 📈 **Amazon CloudWatch Metrics**
* 📊 **CloudWatch Dashboards**
* 🚨 **CloudWatch Alarms**
* 📩 **SNS Topics (Email Alerts)**
* 🧾 **CloudWatch Logs**
* 🔔 **Health & Resource Alerts**

---

## 🗂️ Terraform Backend & State Management

* 🪣 **S3 Remote Backend**
* 🔒 **DynamoDB State Locking Table**
* 🔐 **Encrypted Terraform State**
* 🤝 **Safe Team Collaboration**

---




## ⭐ High-Level Architecture

* Custom VPC with multi-AZ networking
* Public, Private, and Database subnets
* Application Load Balancer
* Auto Scaling EC2 instances
* Amazon EKS cluster
* Secure secrets management
* Centralized logging, monitoring & alerts
* Remote Terraform backend (S3 + DynamoDB)

---

<p align="center">
  <img src="images/architecture.png" width="700" />
</p>



## 🔧 Technologies Used

| Category         | Tools                                 |
| ---------------- | ------------------------------------- |
| IaC              | Terraform                             |
| Cloud Provider   | AWS                                   |
| Networking       | VPC, Subnets, NAT, IGW ,Routing Table |              |
| Compute          | EC2, Auto Scaling Group               |
| Containers       | EKS, ECR                              |
| Load Balancing   | ALB                                   |
| Database         | RDS                                   |
| Security         | IAM, Security Groups, Secrets Manager |
| Storage          | S3                                    |
| Monitoring       | CloudWatch Metrics & Dashboards       |
| Alerts           | CloudWatch Alarms + Email             |
| State Management | S3 + DynamoDB                         |

---

## 📁 Project Structure

```bash
.
├── resources/                 # Terraform using resources blocks
│   ├── netwroking.tf
│   ├── alb.tf
│   ├── ec2.tf
│   ├── ec2-iam.tf
│   ├── rds.tf
│   ├── eks.tf
│   ├── eks-iam.tf
│   ├── ecr.tf
│   ├── cloudwatch.tf
│   ├── backend.tf
│   ├── variables.tf
|   ├── locals.tf
|   ├── outputs.tf
|   ├── provider.tf
│   ├── terraform.tfvars
│   └── s3.tf
│
├── modules/                   # Reusable Terraform modules
│   ├── security-groups/
│   ├── alb/
│   ├── ec2/
│   ├── asg/
│   ├── rds/
│   ├── eks/
│   ├── netwoking/
│   ├── ecr/
│   ├── cloudwatch/
|   ├── s3/
|   └── secrets/
│
├── environments/
│   ├── dev/
│   ├── stage/
│   └── prod/                  
└── README.md
```

---

## 🌐 Networking (VPC Architecture)

* Custom VPC
* **2 Public Subnets**
* **2 Private Subnets**
* **2 Database Subnets**
* Internet Gateway
* NAT Gateway
* Route Tables & Associations
* Multi-AZ design for high availability

✔ Designed for **security**, **scalability**, and **fault tolerance**

---

<p align="center">
  <img src="images/networking.png" width="700" />
</p>


## ⚖️ Load Balancing & Auto Scaling

### Application Load Balancer (ALB)

* Public facing
* Health checks enabled
* Listener rules for traffic routing

### Auto Scaling Group (ASG)

* Private EC2 instances
* Dynamic scaling policies
* Integrated with CloudWatch alarms

---

## 🖥️ Compute Layer

### EC2

* Private subnet deployment
* IAM Instance Profile attached
* Security-hardened access

### 🔑 IAM (EC2 & EKS)

* Least-privilege IAM roles
* Separate roles for:

  * EC2
  * Auto Scaling
  * EKS Control Plane
  * EKS Worker Nodes
  * IRSA (IAM Roles for Service Accounts)

---

## ☸️ Kubernetes (EKS)

* Fully managed EKS cluster
* Worker nodes in private subnets
* IAM roles and policies attached
* Ready for:

  * Helm
  * ArgoCD
  * Canary / Blue-Green deployments

---

## 📦 Container Registry (ECR)

* Secure private ECR repositories
* Image scanning enabled
* Lifecycle policies for cleanup

---

## 🗄️ Database Layer

### Amazon RDS

* Private subnet deployment
* Security group isolation
* Secrets stored securely
* Automated backups enabled

---

## 🔐 Security Best Practices

* No hardcoded secrets
* AWS Secrets Manager integration
* Least privilege IAM policies
* Private networking for backend services
* Remote state locking using DynamoDB
* Secure Security Group rules

---

## 📊 Monitoring, Logging & Alerts

### CloudWatch

* Custom metrics
* Dashboards for:

  * EC2
  * ASG
  * ALB
  * EKS

### Alerts

* Email notifications
* CPU, memory, and health alarms

---

## 🗂️ Remote Backend (Terraform State)

```hcl
backend "s3" {
  bucket         = "terraform-state-bucket"
  key            = "prod/terraform.tfstate"
  region         = "us-east-1"
  dynamodb_table = "terraform-locks"
  encrypt        = true
}
```

✔ Ensures:

* State locking
* Team collaboration
* Safe concurrent deployments

---

## 🌍 Multi-Environment Support

* `variables.tf` for reusable inputs
* `terraform.tfvars` per environment
* Environment isolation (`dev`, `stage`, `prod`)
* Same codebase → multiple environments

---

## 🚀 Deployment Steps

```bash
terraform init
terraform validate
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

---

## 📈 What This Project Demonstrates

✔ Real-world AWS architecture
✔ Terraform best practices
✔ Modular & scalable design
✔ Production-grade security
✔ Monitoring & alerting
✔ DevOps-ready infrastructure

---

## 🧑‍💻 Author

**Akash Kayande**
DevOps | AWS | Terraform | Kubernetes

---
⭐ If you like this project
Give it a ⭐ on GitHub and feel free to fork or raise issues!
