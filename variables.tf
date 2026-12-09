variable "palo_alto_local_rulestack_outbound_untrust_certificate_associations" {
  description = <<EOT
Map of palo_alto_local_rulestack_outbound_untrust_certificate_associations, attributes below
Required:
    - certificate_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    certificate_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

