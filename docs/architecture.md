# Architecture

The infrastructure is organized into reusable modules and separate environment configurations:

- **Storage Account**: stores application and data artifacts.
- **Key Vault**: stores secrets and certificates.
- **Databricks Workspace**: provides managed analytics compute.
- **Log Analytics**: collects platform and application logs.

Dev, test, and production environments use the same modules with environment-specific names and settings.

## Manually managed Azure resources

Resource groups, virtual networks (VNets), and subnets also exist in each environment, but are created manually in the Azure portal and are not managed by Terraform.

