variable "postgresql_flexible_server_firewall_rules" {
  description = <<EOT
Map of postgresql_flexible_server_firewall_rules, attributes below
Required:
    - end_ip_address
    - name
    - server_id
    - start_ip_address
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    end_ip_address   = string
    name             = string
    server_id        = string
    start_ip_address = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_firewall_rules : (
        (length(v.name) >= 1 && length(v.name) <= 128) && (can(regex("^[a-zA-Z0-9-_]+$", v.name)))
      )
    ])
    error_message = "all of: must be between 1 and 128 characters; must only contains numbers, characters and `-`, `_`"
  }
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_firewall_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.server_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

