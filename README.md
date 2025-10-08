# databricks-infra
Infrastructure as Code (IaC) templates for deploying Databricks on Azure and AWS. Includes Terraform modules for workspace provisioning, networking, security, storage, Unity Catalog configuration, and CI/CD automation for multi-environment setups (dev/test/prod).
This repo will contain:

Terraform modules for:

Databricks workspaces (Azure/AWS).

Networking (VPC/VNet, security groups, private endpoints).

Unity Catalog root storage configuration.

Cluster policies, jobs, and workflows deployment.

Integration with Azure DevOps/GitHub Actions for deployment pipelines.

README guides for deployment on both clouds.

Variables and configurations for multi-cloud environment
