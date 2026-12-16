variable "kusto_cluster_customer_managed_keys" {
  description = <<EOT
Map of kusto_cluster_customer_managed_keys, attributes below
Required:
    - cluster_id
Optional:
    - key_name
    - key_vault_id
    - key_version
    - managed_hsm_key_id
    - user_identity
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cluster_id         = string
    key_name           = optional(string)
    key_vault_id       = optional(string)
    key_version        = optional(string)
    managed_hsm_key_id = optional(string)
    user_identity      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.kusto_cluster_customer_managed_keys : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_cluster_customer_managed_keys : (
        v.key_vault_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.key_vault_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_cluster_customer_managed_keys : (
        v.key_name == null || (length(v.key_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_cluster_customer_managed_keys : (
        v.key_version == null || (length(v.key_version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_cluster_customer_managed_keys : (
        v.user_identity == null || (can(regex("^(/[^/]+/[^/]+)+$", v.user_identity)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

