data "aws_ebs_default_kms_key" "ebs_default_kms_key_lookup" {
  for_each = var.ebs_default_kms_key_lookup

  region = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

