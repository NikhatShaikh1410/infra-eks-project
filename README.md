# Terraform AWS EKS Infrastructure

## 📌 About the Project
This project automates the provisioning of an **Amazon Elastic Kubernetes Service (EKS)** cluster along with the required networking resources using **Terraform**.  
It creates:
- VPC with public, private, and intra subnets
- Internet Gateway & NAT Gateway
- EKS Control Plane
- EKS Managed Node Groups
- Essential Kubernetes add-ons (VPC CNI, kube-proxy, CoreDNS)

## 🏗 Architecture
VPC
├── Public Subnets → Internet Gateway
├── Private Subnets → NAT Gateway
└── Intra Subnets → EKS Control Plane

markdown
Copy
Edit

EKS Cluster
- Kubernetes version: `1.31`
- Node Group: Spot instances (`t2.medium`)
- Auto-scaling enabled

## ⚙️ Prerequisites
Before using this Terraform project, ensure you have:
- [Terraform](https://developer.hashicorp.com/terraform/downloads) ≥ 1.3 installed
- AWS CLI configured (`aws configure`)
- An AWS account with permissions to create EKS resources
- Git installed (for version control)

## 📂 Project Structure
terraform-eks/
├── provider.tf # AWS provider configuration
├── locals.tf # Local variables
├── vpc.tf # VPC and networking setup
├── eks.tf # EKS cluster and node group
├── terraform.tf # Terraform settings
└── README.md # Project documentation
