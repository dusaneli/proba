# Prod Environment

Initialize and apply this environment:

```bash
terraform init -backend-config=backend.hcl
terraform plan -var-file=prod.tfvars
terraform apply -var-file=prod.tfvars
```
