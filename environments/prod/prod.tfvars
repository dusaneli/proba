subscription_id                       = "4e16b1eb-b318-4396-987a-8683bee8f5ed"
location                              = "West Europe"
environment                           = "prod"
storage_container_names               = ["bronze", "silver", "gold"]
ip_rules                              = []
additional_virtual_network_subnet_ids = []
account_replication_type              = "GRS"
delete_retention_days                 = 14
tags = {
  environment = "prod"
  managed_by  = "terraform"
}