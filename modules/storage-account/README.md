# Storage Account Module

Creates an Azure StorageV2 account with TLS 1.2, HTTPS-only traffic, and public blob access disabled.

Set `container_names` to a set of blob container names to create multiple containers. It defaults to `["vhds"]`.


<!-- BEGIN_TF_DOCS -->
## Required Inputs

The following input variables are required:

### <a name="input_container_names"></a> [container\_names](#input\_container\_names)

Description: Names of blob containers to create in the storage account.

Type: `set(string)`

### <a name="input_delete_retention_days"></a> [delete\_retention\_days](#input\_delete\_retention\_days)

Description: The number of days that the soft delete retention policy is enabled for.

Type: `number`

### <a name="input_location"></a> [location](#input\_location)

Description: Azure region.

Type: `string`

### <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id)

Description: The ID of the Log Analytics Workspace to send diagnostic logs to.

Type: `string`

### <a name="input_name"></a> [name](#input\_name)

Description: Globally unique storage account name.

Type: `string`

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: Name of the resource group.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_account_replication_type"></a> [account\_replication\_type](#input\_account\_replication\_type)

Description: Storage account replication type.

Type: `string`

Default: `"LRS"`

### <a name="input_account_tier"></a> [account\_tier](#input\_account\_tier)

Description: Storage account tier.

Type: `string`

Default: `"Standard"`

### <a name="input_ip_rules"></a> [ip\_rules](#input\_ip\_rules)

Description: List of IP rules to allow access to the storage account.

Type: `list(string)`

Default: `[]`

### <a name="input_tags"></a> [tags](#input\_tags)

Description: Tags applied to the resource.

Type: `map(string)`

Default: `{}`

### <a name="input_virtual_network_subnet_ids"></a> [virtual\_network\_subnet\_ids](#input\_virtual\_network\_subnet\_ids)

Description: List of virtual network subnet IDs to allow access to the storage account.

Type: `list(string)`

Default: `[]`

## Outputs

The following outputs are exported:

### <a name="output_id"></a> [id](#output\_id)

Description: Storage account resource ID.

### <a name="output_name"></a> [name](#output\_name)

Description: Storage account name.
<!-- END_TF_DOCS -->