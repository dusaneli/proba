# Terraform Azure Infrastructure

This repository provides reusable Terraform modules and environment configurations for Azure resources.

## Structure

- `modules/` contains reusable Azure resource modules.
- `environments/` contains dev, test, and prod configurations.
- `scripts/` contains common Terraform workflow commands.
- `.github/workflows/` contains validation and deployment pipelines.
- `docs/architecture.md` describes the infrastructure layout.

## Usage

Initialize and apply an environment:

```bash
cd environments/dev
terraform init -backend-config=backend.hcl
terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```

Run formatting and validation from the repository root:

```bash
./scripts/fmt-validate.sh
```
