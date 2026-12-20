subscription_id = "4e16b1eb-b318-4396-987a-8683bee8f5ed"
location        = "West Europe"
environment     = "dev"
bypass = [
  "AzureServices"
]
ip_rules = []
virtual_network_subnet_ids = [
    "/subscriptions/4e16b1eb-b318-4396-987a-8683bee8f5ed/resourceGroups/rg-dbx-test-dule-vnet-dev/providers/Microsoft.Network/virtualNetworks/vnet-dbx-test-dule-dev/subnets/snet-dbx-public",
    "/subscriptions/4e16b1eb-b318-4396-987a-8683bee8f5ed/resourceGroups/rg-dbx-test-dule-vnet-dev/providers/Microsoft.Network/virtualNetworks/vnet-dbx-test-dule-dev/subnets/snet-dbx-private"
  ]
delete_retention_days = 7
tags = {
  environment = "dev"
  managed_by  = "terraform"
}
