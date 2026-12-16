variable "key_vault_encrypted_value_lookup" {
  description = <<EOT
Map of key_vault_encrypted_value_lookup, attributes below
Required:
    - algorithm
    - key_vault_key_id
Optional:
    - encrypted_data
    - plain_text_value
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    algorithm        = string
    key_vault_key_id = string
    encrypted_data   = optional(string)
    plain_text_value = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.key_vault_encrypted_value_lookup : (
        contains(["RSA1_5", "RSA-OAEP", "RSA-OAEP-256"], v.algorithm)
      )
    ])
    error_message = "must be one of: \"RSA1_5\", \"RSA-OAEP\", \"RSA-OAEP-256\""
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

