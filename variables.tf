variable "ebs_default_kms_key_lookup" {
  description = <<EOT
Map of ebs_default_kms_key_lookup, attributes below
Optional:
    - region
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    region = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
}

