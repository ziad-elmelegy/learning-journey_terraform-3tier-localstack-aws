# 3-Tier AWS Infrastructure with Terraform & LocalStack

A modular Terraform project provisioning a multi-tier cloud infrastructure locally on **LocalStack** (`us-east-1`), structured around reusable modules (`storage`, `network`, `security`, and `compute`), Multi-AZ subnet segmentation, security group chaining, and consistent resource tagging.

## Architecture Overview

The infrastructure is organized into three logical tiers across two Availability Zones (`us-east-1a` and `us-east-1b`) inside a `10.0.0.0/16` VPC:

* **Storage Layer (`modules/storage`)**
  * Provisions an S3 bucket (`ziad-devops-project`) using path-style addressing for local object storage testing.
* **Network Layer (`modules/network`)**
  * **VPC (`10.0.0.0/16`)** with DNS support and DNS hostnames enabled.
  * **Tier 1 — Public Subnets:** `10.0.1.0/24` (`us-east-1a`) and `10.0.11.0/24` (`us-east-1b`), associated with a Public Route Table routing `0.0.0.0/0` through an Internet Gateway (`igw`).
  * **Tier 2 — Private App Subnets:** `10.0.2.0/24` (`us-east-1a`) and `10.0.12.0/24` (`us-east-1b`), associated with a Private Route Table.
  * **Tier 3 — Private DB Subnets:** `10.0.3.0/24` (`us-east-1a`) and `10.0.13.0/24` (`us-east-1b`), isolated in private routing for database workloads.
* **Security Layer (`modules/security`)**
  * Implements **Security Group Chaining** rather than broad CIDR access between tiers:
    * **`alb_sg` (Tier 1):** Allows inbound HTTP (`80`) from `0.0.0.0/0`.
    * **`app_sg` (Tier 2):** Allows inbound HTTP (`80`) strictly from `alb_sg`, plus internal VPC SSH (`22`) from `10.0.0.0/16`.
    * **`db_sg` (Tier 3):** Allows inbound MySQL (`3306`) strictly from `app_sg`.
* **Compute Layer (`modules/compute`)**
  * **Web / Edge Server (`web_server`):** Deployed in the first public subnet (`10.0.1.0/24`) with `alb_sg` and `user_data` provisioning Nginx.
  * **Application Servers (`app_server[0..1]`):** Deployed across the private app subnets (`10.0.2.0/24` and `10.0.12.0/24`) with `app_sg` and Nginx `user_data`.
  * **Database Server (`db_server`):** Deployed in the first private DB subnet (`10.0.3.0/24`) with `db_sg` and MySQL server `user_data`.

## Design Decisions & LocalStack Notes

* **EC2 Database & Web Instances instead of Managed RDS / ELBv2:** LocalStack Community Edition does not include `rds` or `elbv2` services (`501` license restriction). To keep a complete 3-tier topology testable locally with real security group chaining (`alb_sg` -> `app_sg` -> `db_sg`), a dedicated database EC2 instance in the private DB tier and a public web EC2 instance are used.
* **LocalStack Provider Configuration:** The AWS provider (`~> 5.0`) is configured with dummy credentials (`test` / `test`), credential/metadata validation skips, and explicit LocalStack endpoints (`http://localhost:4566`) for `s3`, `ec2`, `rds`, `elbv2`, `autoscaling`, and `iam`.

## Project Structure

```text
.
├── main.tf
├── variables.tf
├── outputs.tf
├── dev.tfvars
└── modules/
    ├── storage/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    ├── network/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    ├── security/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── compute/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Prerequisites

* [Terraform](https://developer.hashicorp.com/terraform/downloads) (`>= 1.x` with `hashicorp/aws` provider `~> 5.0`)
* [LocalStack](https://www.localstack.cloud/) running locally on `http://localhost:4566`
* *(Optional)* [AWS CLI](https://aws.amazon.com/cli/) for inspecting provisioned resources

## Usage

1. **Ensure LocalStack is running** on `http://localhost:4566`.

2. **Initialize and validate the configuration:**
   ```bash
   terraform init
   terraform fmt -recursive
   terraform validate
   ```

3. **Preview and apply the infrastructure:**
   ```bash
   terraform plan -var-file="dev.tfvars"
   terraform apply -var-file="dev.tfvars"
   ```

4. **Inspect outputs and verify via AWS CLI (optional):**
   ```bash
   terraform output

   AWS_ENDPOINT_URL=http://localhost:4566 \
   AWS_DEFAULT_REGION=us-east-1 \
   AWS_ACCESS_KEY_ID=test \
   AWS_SECRET_ACCESS_KEY=test \
   aws ec2 describe-instances \
     --query "Reservations[*].Instances[*].{ID:InstanceId,Name:Tags[?Key=='Name']|[0].Value,Tier:Tags[?Key=='Tier']|[0].Value,PrivateIP:PrivateIpAddress,Subnet:SubnetId}" \
     --output table
   ```

5. **Clean up resources:**
   ```bash
   terraform destroy -var-file="dev.tfvars"
   ```