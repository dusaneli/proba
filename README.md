# Terraform Azure Infrastructure

This repository provides reusable Terraform modules and environment configurations for Azure resources.

## Structure

- `modules/` contains reusable Azure resource modules.
- `environments/` contains dev, test, and prod configurations.
- `scripts/` contains common Terraform workflow commands.
- `.github/workflows/` contains validation and deployment pipelines.
- `docs/architecture.md` describes the infrastructure layout.

## Usage

Set values for Terraform variables only in the environment's `.tfvars` file:

- `environments/dev/dev.tfvars`
- `environments/test/test.tfvars`
- `environments/prod/prod.tfvars`

For example, update `environments/dev/dev.tfvars` with values for the variables used by that environment:

```hcl
subscription_id = "00000000-0000-0000-0000-000000000000"
location        = "West Europe"
environment     = "dev"

tags = {
  environment = "dev"
  managed_by  = "terraform"
}
```

Do not provide variable values through Terraform CLI options or environment variable files. Pass the `.tfvars` file when running Terraform so the environment values are used:

Initialize and apply an environment:

```bash
cd environments/dev
terraform init -backend-config=backend.hcl
terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```

Initialize an environment and run repository formatting and validation:

```bash
./scripts/init.sh dev
```
