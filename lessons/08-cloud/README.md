# Lesson 8 – Cloud ☁️

> Cloud fundamentals through an AWS lens, plus a **working Infrastructure-as-Code lab** that builds a Windows domain in AWS with **Terraform** and **Ansible**.

📺 **Videos:** 🔜 Coming soon

## Contents
- [🧪 Lab: Windows domain in AWS with Terraform + Ansible](#-lab-windows-domain-in-aws-with-terraform--ansible)
- [AWS Cloud Practitioner notes](#aws-cloud-practitioner-notes)
  - [Compute](#compute) · [Global infrastructure](#global-infrastructure) · [Networking](#networking) · [Storage](#storage) · [Databases](#databases) · [Security](#security) · [Monitoring](#monitoring--governance) · [Pricing & support](#pricing--support) · [Migration](#migration) · [Well-Architected](#well-architected-framework)

---

## 🧪 Lab: Windows domain in AWS with Terraform + Ansible

```text
 Terraform (provision)                         Ansible (configure)
 ────────────────────────────────────          ─────────────────────────────────────
 VPC + subnet + IGW + routes                   DC01  → promote to Domain Controller
 Security group (RDP/WinRM from YOUR IP)  ──▶  CLIENT0..n → point DNS at DC, join domain
 1 × DC + n × clients (Windows Server 2022)    (auto-reboots and waits)
 inventory.ini generated automatically
```

| Folder | What's inside |
|---|---|
| [`terraform/`](terraform/) | `main.tf`, `variables.tf`, `outputs.tf`, the WinRM bootstrap script and an example `terraform.tfvars` |
| [`ansible/`](ansible/) | `site.yml` playbook, `requirements.yml`, example vault file |

### Run it
```bash
# 1. Provision (needs AWS credentials: aws configure)
cd terraform
cp terraform.tfvars.example terraform.tfvars      # set admin_cidr to YOUR public IP/32
export TF_VAR_admin_password='<Strong-Lab-Password-1!>'
terraform init && terraform plan && terraform apply

# 2. Configure
cd ../ansible
ansible-galaxy collection install -r requirements.yml
pip install pywinrm
cp group_vars/all/vault.yml.example group_vars/all/vault.yml   # same password as above
ansible-vault encrypt group_vars/all/vault.yml
ansible-playbook -i ../terraform/inventory.ini site.yml --ask-vault-pass

# 3. Tear down when finished (stop the bill!)
cd ../terraform && terraform destroy
```

**Security built in:** no hard-coded passwords (Terraform sensitive variables + Ansible Vault). RDP and WinRM are open **only to your IP**, WinRM uses HTTPS (5986), the disks are encrypted, and `.gitignore` keeps state and secrets out of Git.

> 💸 Windows instances cost money by the hour. Always `terraform destroy` after the lab.
> ⚠️ This is a lab. The self-signed WinRM certificate and public IPs are fine for learning, not for production.

---

## AWS Cloud Practitioner notes

### Compute

**EC2 instance families**
| Family | Optimised for | Example use |
|---|---|---|
| General purpose (M, T) | Balanced | Web servers, dev boxes |
| Compute optimised (C) | CPU | Batch processing, gaming servers |
| Memory optimised (R, X) | RAM | Databases, in-memory caches |
| Accelerated computing (P, G, Inf) | GPU / ML chips | AI/ML, graphics |
| Storage optimised (I, D) | Local disk I/O | Data warehousing |

Instance name suffixes: **g** = AWS Graviton (ARM) · **a** = AMD · **i** = Intel · **n** = enhanced networking · **d** = local NVMe storage
→ https://aws.amazon.com/ec2/instance-types/

**Other compute services**
| Service | What it does |
|---|---|
| **EC2 Auto Scaling** | Adds/removes instances to meet demand (min / desired / max, scheduled or dynamic) |
| **Elastic Load Balancing (ELB)** | Spreads traffic across instances; works with Auto Scaling |
| **AWS Lambda** | Serverless: run code on a trigger and pay per request |
| **Amazon ECS** | Run Docker containers |
| **Amazon EKS** | Managed Kubernetes (K8s) |
| **AWS Fargate** | Serverless compute for ECS/EKS: pay only for what containers use |
| **Amazon SNS** | Publish/subscribe notifications (email, SMS, HTTP) |
| **Amazon SQS** | Message **queues** that decouple application components |
| **Amazon EventBridge** | Event bus and scheduled events |

### Global infrastructure
- **Region:** a geographic area containing multiple (usually 3+) **Availability Zones**. Choose one based on **compliance, proximity to customers, available services and price**.
- **Availability Zone (AZ):** one or more data centres with independent power and networking.
- **Edge locations:** used by **CloudFront** (CDN) and **Route 53** (DNS) to serve content close to users.
- **AWS Outposts:** AWS hardware running in *your* data centre (low latency, data residency).
- **Ways to interact:** Console · CLI · SDKs / API · Infrastructure as Code (CloudFormation, Terraform).

### Networking
| Service / concept | What it does |
|---|---|
| **VPC** | Your isolated private network in AWS |
| **Public subnet** | Has a route to an Internet Gateway (web servers) |
| **Private subnet** | No direct internet route (databases) |
| **Virtual Private Gateway / Site-to-Site VPN** | Encrypted tunnel to on-premises |
| **AWS Direct Connect** | Dedicated private line from on-premises to AWS |
| **Route 53** | Managed DNS and domain registration |
| **CloudFront** | Content Delivery Network |

**Network ACL vs Security Group**
| | Network ACL | Security Group |
|---|---|---|
| Applies to | **Subnet** | **Instance (ENI)** |
| State | **Stateless**: needs explicit inbound *and* outbound rules | **Stateful**: return traffic allowed automatically |
| Default | Allows all in/out | **Denies all inbound**, allows all outbound |
| Rules | Allow **and** deny | Allow only |

### Storage
| Type | Service | Notes |
|---|---|---|
| **Block** | **EBS** volumes | Like a hard drive attached to one EC2 instance. Persists. **Snapshots** are incremental. |
| | **Instance store** | Temporary (ephemeral) disk, lost when the instance stops |
| **Object** | **S3** | Unlimited storage, regional, write once / read many, versioning |
| **File** | **EFS** (Linux) · **FSx** (Windows, Lustre, NetApp) | Shared storage across many instances and AZs |

**S3 storage classes**
| Class | Use |
|---|---|
| S3 Standard | Frequently accessed; stored across 3+ AZs |
| S3 Intelligent-Tiering | Unknown or changing access patterns; moves data automatically |
| S3 Standard-IA | Infrequent access, rapid retrieval |
| S3 One Zone-IA | Infrequent access, one AZ only (cheaper, less resilient) |
| S3 Glacier Instant / Flexible Retrieval | Archive (milliseconds / minutes to hours) |
| S3 Glacier Deep Archive | Cheapest; retrieval within 12 hours (compliance archives) |

### Databases
| Service | Type | Notes |
|---|---|---|
| **Amazon RDS** | Relational (SQL) | Managed MySQL, PostgreSQL, MariaDB, Oracle, SQL Server. Backups, patching, encryption. |
| **Amazon Aurora** | Relational | AWS's high-performance MySQL/PostgreSQL-compatible engine |
| **Amazon DynamoDB** | NoSQL key-value | Serverless, auto-scaling, millisecond latency |
| **DynamoDB Accelerator (DAX)** | Cache | Microsecond reads for DynamoDB |
| **Amazon Redshift** | Data warehouse | Analytics at scale |
| **Amazon DocumentDB** | Document | MongoDB-compatible |
| **Amazon Neptune** | Graph | Social networks, fraud detection, knowledge graphs |
| **Amazon ElastiCache** | In-memory | Redis / Valkey / Memcached |
| **AWS DMS** | Migration | Move databases into AWS with minimal downtime |

> Relational = tables with **primary and foreign keys**. Key-value = **key** (`name`) → **value** (`Tom`).

### Security
**Shared Responsibility Model:** AWS secures **the cloud** (hardware, facilities, global network). **You** secure what's **in the cloud** (data, IAM, OS patching, configuration).

| Service | What it does |
|---|---|
| **IAM** | Users, groups, **roles** (temporary credentials) and **policies** (JSON). Follow **least privilege**, enforce **MFA**, lock away the root user. |
| **AWS Organizations + SCPs** | Central control of multiple accounts; Service Control Policies set the maximum permissions |
| **AWS Artifact** | On-demand compliance reports (ISO, SOC) and agreements |
| **AWS WAF** | Web Application Firewall: protects web apps from SQLi, XSS and similar |
| **AWS Shield** | DDoS protection. **Standard** is free; **Advanced** is paid with a 24/7 response team. |
| **Amazon Inspector** | Automated vulnerability scanning of EC2, container images and Lambda |
| **Amazon GuardDuty** | Threat detection from CloudTrail, VPC Flow Logs and DNS logs |
| **AWS KMS** | Create and manage encryption keys |

### Monitoring & governance
| Service | What it does |
|---|---|
| **CloudWatch** | Metrics, logs, dashboards and **alarms** that trigger actions |
| **CloudTrail** | **Audit log** of every API call: who did what, when and from where |
| **Trusted Advisor** | Best-practice checks: cost, performance, security, fault tolerance, service limits |

### Pricing & support
**EC2 purchasing options**
| Option | Best for | Saving vs On-Demand |
|---|---|---|
| On-Demand | Short-term, unpredictable | n/a (pay as you go) |
| Savings Plans (Compute / EC2 Instance) | Steady usage, 1 or 3 year commitment | Up to ~66% / ~72% |
| Reserved Instances | Steady usage, 1 or 3 year term | Up to ~72% |
| Spot Instances | Flexible, interruptible workloads | Up to ~90% |
| Dedicated Hosts | BYOL software licensed per socket/core, compliance | n/a |
| Dedicated Instances | Hardware not shared with other customers | n/a |

- **Pricing principles:** pay as you go · pay less when you reserve · pay less per unit at volume.
- **Consolidated billing (Organizations):** one bill for many accounts, with volume discounts shared.
- **AWS Budgets:** alerts when cost or usage passes a threshold. **Cost Explorer:** visualise spend.
- **AWS Pricing Calculator:** estimate before you build.
- **Support plans:** Basic (free) → Developer → Business → Enterprise On-Ramp → **Enterprise** (includes a **Technical Account Manager**).
- **AWS Marketplace:** an app store of third-party software for AWS.

### Migration
**The 7 Rs**
| Strategy | Meaning |
|---|---|
| **Rehost** | "Lift and shift" (VM → EC2) |
| **Replatform** | "Lift, tinker and shift" (e.g. move a DB to RDS) |
| **Refactor / Re-architect** | Rebuild as cloud-native |
| **Repurchase** | Move to SaaS |
| **Retain** | Keep on-premises for now (legacy) |
| **Retire** | Switch it off |
| **Relocate** | Move a whole platform (e.g. VMware Cloud on AWS) |

- **AWS Snowball Edge:** a rugged device for moving terabytes offline (Snowcone and Snowmobile have been retired).
- **Cloud Adoption Framework (CAF):** 6 perspectives: Business, People, Governance, Platform, Security, Operations.

### Well-Architected Framework
1. **Operational Excellence:** automate, make small frequent changes, document, learn from failure
2. **Security:** least privilege, traceability, encrypt data at rest and in transit, automate security
3. **Reliability:** recover automatically, scale horizontally, test recovery
4. **Performance Efficiency:** use the right resource types, go global in minutes, go serverless
5. **Cost Optimisation:** pay only for what you use, measure efficiency
6. **Sustainability:** minimise the environmental impact of workloads

---
⬅️ [Back to course home](../../README.md)
