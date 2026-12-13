# Test Environment

Initialize and apply this environment:

```bash
terraform init -backend-config=backend.hcl
terraform plan -var-file=test.tfvars
terraform apply -var-file=test.tfvars
```

