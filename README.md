terraform-azure-infra/
│
├── .github/
│   └── workflows/
│       ├── terraform-plan.yml          # PR validation (plan for changed envs)
│       ├── terraform-apply-dev.yml     # Apply on merge to dev
│       ├── terraform-apply-test.yml    # Apply on merge to test
│       ├── terraform-apply-prod.yml    # Apply on merge to main (prod)
│       └── terraform-lint.yml          # tflint / fmt / validate / tfsec
│
├── docs/
│   ├── architecture.md
│   ├── conventions.md
│   └── onboarding.md
│
├── modules/                             # Reusable resource modules (no env logic)
│   ├── resource-group/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── versions.tf
│   │   └── README.md
│   ├── networking/
│   │   ├── main.tf                      # vnet, subnets, NSGs, route tables
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── versions.tf
│   │   └── README.md
│   ├── virtual-machine/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── versions.tf
│   │   └── README.md
│   ├── storage-account/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── versions.tf
│   │   └── README.md
│   ├── key-vault/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── versions.tf
│   │   └── README.md
│   └── app-service/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── versions.tf
│       └── README.md
│
├── environments/                        # One "live" root per environment
│   ├── dev/
│   │   ├── main.tf                      # Composes modules for dev
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── providers.tf                 # azurerm provider + backend config
│   │   ├── versions.tf
│   │   ├── backend.hcl                  # partial backend config (state location)
│   │   ├── dev.tfvars                   # dev-specific values
│   │   └── README.md
│   ├── test/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── providers.tf
│   │   ├── versions.tf
│   │   ├── backend.hcl
│   │   ├── test.tfvars
│   │   └── README.md
│   └── prod/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── providers.tf
│       ├── versions.tf
│       ├── backend.hcl
│       ├── prod.tfvars
│       └── README.md
│
├── bootstrap/                           # One-time setup: state storage + identity
│   ├── main.tf                          # Storage account for tfstate, SP, RBAC
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   └── README.md
│
├── scripts/
│   ├── init.sh                          # terraform init with backend.hcl
│   ├── plan.sh
│   ├── apply.sh
│   └── fmt-validate.sh
│
├── .gitignore
├── .pre-commit-config.yaml
├── .tflint.hcl
├── .terraform-docs.yml
├── Makefile
└── README.md