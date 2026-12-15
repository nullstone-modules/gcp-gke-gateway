variable "post_quantum_key_exchange" {
  type        = string
  nullable    = false
  default     = ""
  description = <<EOF
Controls whether the HTTPS load balancer offers post-quantum key exchange (X25519MLKEM768) to clients that support it.
By default, this is not set and Google Cloud decides. Google Cloud has offered it since October 2026.
Set to `ENABLED` to always offer it, or `DEFERRED` to turn it off until October 2027.
EOF

  validation {
    condition     = contains(["", "DEFAULT", "ENABLED", "DEFERRED"], var.post_quantum_key_exchange)
    error_message = "post_quantum_key_exchange must be empty, DEFAULT, ENABLED, or DEFERRED."
  }
}
