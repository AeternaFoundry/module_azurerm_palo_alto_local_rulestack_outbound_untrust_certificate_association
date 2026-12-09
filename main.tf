resource "azurerm_palo_alto_local_rulestack_outbound_untrust_certificate_association" "palo_alto_local_rulestack_outbound_untrust_certificate_associations" {
  for_each = var.palo_alto_local_rulestack_outbound_untrust_certificate_associations

  certificate_id = each.value.certificate_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

