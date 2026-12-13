```text
terraform-azure-infra/
|
+-- .github/
|   +-- workflows/
|       +-- terraform-plan.yml          # PR validation
|       +-- terraform-apply-dev.yml     # Apply on dev
|       +-- terraform-apply-test.yml    # Apply on test
|       +-- terraform-apply-prod.yml    # Apply on prod
|       +-- terraform-lint.yml          # tflint / fmt / validate / tfsec
|
+-- docs/
|   +-- architecture.md
|
+-- modules/                            
|   +-- storage-account/
|   |   +-- main.tf
|   |   +-- variables.tf
|   |   +-- outputs.tf
|   |   +-- versions.tf
|   |   +-- README.md
|   +-- key-vault/
|   |   +-- main.tf
|   |   +-- variables.tf
|   |   +-- outputs.tf
|   |   +-- versions.tf
|   |   +-- README.md
|   +-- databricks-workspace/
|   |   +-- main.tf
|   |   +-- variables.tf
|   |   +-- outputs.tf
|   |   +-- versions.tf
|   |   +-- README.md
|   +-- log-analytics/
|       +-- main.tf
|       +-- variables.tf
|       +-- outputs.tf
|       +-- versions.tf
|       +-- README.md
|
+-- environments/                     
|   +-- dev/
|   |   +-- main.tf                     
|   |   +-- variables.tf
|   |   +-- outputs.tf
|   |   +-- providers.tf                
|   |   +-- versions.tf
|   |   +-- backend.hcl            
|   |   +-- dev.tfvars                  
|   |   +-- README.md
|   +-- test/
|   |   +-- main.tf
|   |   +-- variables.tf
|   |   +-- outputs.tf
|   |   +-- providers.tf
|   |   +-- versions.tf
|   |   +-- backend.hcl
|   |   +-- test.tfvars
|   |   +-- README.md
|   +-- prod/
|       +-- main.tf
|       +-- variables.tf
|       +-- outputs.tf
|       +-- providers.tf
|       +-- versions.tf
|       +-- backend.hcl
|       +-- prod.tfvars
|       +-- README.md
|
+-- scripts/
|   +-- init.sh                        
|   +-- plan.sh
|   +-- apply.sh
|   +-- fmt-validate.sh
|
+-- .gitignore
+-- .pre-commit-config.yaml
+-- .tflint.hcl
+-- .terraform-docs.yml
+-- README.md
```
