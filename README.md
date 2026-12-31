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

## GitHub Actions Azure authentication

The GitHub Actions workflows authenticate Terraform to Azure using OIDC with a Microsoft Entra service principal; they do not use a client secret. In the repository's **Settings > Secrets and variables > Actions**, configure these repository secrets:

- `AZURE_CLIENT_ID`: service principal application (client) ID.
- `AZURE_TENANT_ID`: Microsoft Entra tenant ID.
- `AZURE_SUBSCRIPTION_ID`: subscription ID used by the Terraform environments.

Add federated credentials to that service principal for the GitHub Actions issuer `https://token.actions.githubusercontent.com` and audience `api://AzureADTokenExchange`. The workflows use these subjects:

- `repo:dusaneli@34170257/proba@112790049:ref:refs/heads/main` for the plan jobs in manually dispatched apply workflows.
- `repo:dusaneli@34170257/proba@112790049:pull_request` for PR validation.
- `repo:dusaneli@34170257/proba@112790049:environment:dev`, `repo:dusaneli@34170257/proba@112790049:environment:test`, and `repo:dusaneli@34170257/proba@112790049:environment:prod` for the corresponding apply jobs.

Run manually dispatched apply workflows from the `main` branch so their plan jobs match the configured federated credential.

The PR workflow uses the remote state backend and OIDC; PRs from forks are skipped because GitHub does not provide repository secrets to them. Grant the service principal `Storage Blob Data Contributor` on the Terraform state container and only the Azure resource permissions needed for planning and deployment. Configure the GitHub `dev`, `test`, and `prod` environments with any required deployment protection rules.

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
```

Initialize an environment and run repository formatting and validation:

```bash
./scripts/init.sh dev
```
