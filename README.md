# GCP VPC & Firewall Provisioning with Terraform

Hands-on Infrastructure as Code (IaC) practice using Terraform on Google Cloud Platform (GCP).
This lab provisions a custom VPC network and a firewall rule that allows ICMP and selected TCP
ports for VM instances carrying the `web` network tag.

## What This Lab Creates

- A VPC network named `test-network-lab` with automatic subnet creation.
- A firewall rule named `test-firewall-lab`.
- ICMP access.
- TCP access on ports `80`, `8080`, and `1000-2000`.
- Access limited to instances with the `web` source tag.

## Prerequisites

- Terraform installed locally.
- A GCP project with billing enabled.
- Google Cloud credentials configured for Terraform, such as Application Default Credentials:

  ```bash
  gcloud auth application-default login
  ```

- The Compute Engine API enabled in the target project.

## Workflow

1. Initialize Terraform:

   ```bash
   terraform init
   ```

2. Review the planned changes:

   ```bash
   terraform plan -var="project_id=YOUR_GCP_PROJECT_ID"
   ```

3. Provision the lab resources:

   ```bash
   terraform apply -var="project_id=YOUR_GCP_PROJECT_ID"
   ```

4. Remove the temporary lab resources when finished:

   ```bash
   terraform destroy -var="project_id=YOUR_GCP_PROJECT_ID"
   ```

## Security Note

This configuration is intentionally designed as a learning lab. In production, firewall rules
should follow least privilege: restrict `source_ranges`, avoid broad port ranges such as
`1000-2000` unless required, and manage the project ID and credentials outside the repository.
Never commit service-account keys, Terraform state files, or other secrets.
