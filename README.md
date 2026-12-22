# Terraform Azure Infrastructure

This repository provides reusable Terraform modules and environment configurations for Azure resources.

## Structure

- `modules/` contains reusable Azure resource modules.
- `environments/` contains dev, test, and prod configurations.
- `scripts/` contains common Terraform workflow commands.
- `.github/workflows/` contains validation and deployment pipelines.
- `docs/architecture.md` describes the infrastructure layout.

## Prerequisites

Install the following tools before using this repository:

- [Terraform](https://developer.hashicorp.com/terraform/install) 1.17.3 or newer
- [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli)
- [TFLint](https://github.com/terraform-linters/tflint)
- [pre-commit](https://pre-commit.com/)
- [terraform-docs](https://terraform-docs.io/user-guide/installation/) for generating module documentation
- Git and Bash

Initialize TFLint and pre-commit:

```bash
TFLINT_CONFIG_FILE="$PWD/.tflint.hcl" tflint --init
pre-commit install
```

Authenticate to Azure and select the subscription used by the environment:

```bash
az login
az account set --subscription "<subscription-id>"
az account show
```

The Azure identity running Terraform needs permission to manage the resources and read or write the backend state in the resource group and storage account configured by `environments/<environment>/backend.hcl`. Update the matching environment `.tfvars` file and backend configuration when moving to a different Azure subscription or state storage account.

Verify the toolchain:

```bash
terraform version
az version
TFLINT_CONFIG_FILE="$PWD/.tflint.hcl" tflint --version
pre-commit --version
terraform-docs --version
```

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
