variable "bot_channel_lines" {
  description = <<EOT
Map of bot_channel_lines, attributes below
Required:
    - bot_name
    - location
    - resource_group_name
    - line_channel (block):
        - access_token (required)
        - secret (required)
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    bot_name            = string
    location            = string
    resource_group_name = string
    line_channel = list(object({
      access_token = string
      secret       = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        length(v.line_channel) >= 1
      )
    ])
    error_message = "Each line_channel list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        (length(v.bot_name) >= 4 && length(v.bot_name) <= 42) && (can(regex("^[a-zA-Z0-9][a-zA-Z0-9_-]*$", v.bot_name)))
      )
    ])
    error_message = "all of: must be between 4 and 42 characters; must start with a letter or digit and may only contain alphanumeric characters, underscores and dashes"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        alltrue([for item in v.line_channel : (length(item.access_token) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_lines : (
        alltrue([for item in v.line_channel : (length(item.secret) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
}

