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
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_local_rulestack_outbound_untrust_certificate_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.certificate_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

