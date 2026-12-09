variable "scheduler_schedule_groups" {
  description = <<EOT
Map of scheduler_schedule_groups, attributes below
Optional:
    - name
    - name_prefix
    - region
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    name        = optional(string)
    name_prefix = optional(string)
    region      = optional(string)
    tags        = optional(map(string))
    tags_all    = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

