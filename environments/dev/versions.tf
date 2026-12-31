terraform {
  required_version = ">= 1.17.3"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16.0"
    }
  }

  backend "azurerm" {
    use_oidc         = true
    use_azuread_auth = true
    use_cli          = false
  }
}

