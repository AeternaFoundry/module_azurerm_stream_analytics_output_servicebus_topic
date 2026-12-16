variable "stream_analytics_output_servicebus_topics" {
  description = <<EOT
Map of stream_analytics_output_servicebus_topics, attributes below
Required:
    - name
    - resource_group_name
    - servicebus_namespace
    - stream_analytics_job_name
    - topic_name
    - serialization (block):
        - encoding (optional)
        - field_delimiter (optional)
        - format (optional)
        - type (required)
Optional:
    - authentication_mode
    - property_columns
    - shared_access_policy_key
    - shared_access_policy_key_key_vault_id (with shared_access_policy_key_key_vault_secret_name, reads shared_access_policy_key from Key Vault instead)
    - shared_access_policy_key_key_vault_secret_name (with shared_access_policy_key_key_vault_id, reads shared_access_policy_key from Key Vault instead)
    - shared_access_policy_name
    - system_property_columns
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                                           = string
    resource_group_name                            = string
    servicebus_namespace                           = string
    stream_analytics_job_name                      = string
    topic_name                                     = string
    authentication_mode                            = optional(string)
    property_columns                               = optional(list(string))
    shared_access_policy_key                       = optional(string)
    shared_access_policy_key_key_vault_id          = optional(string)
    shared_access_policy_key_key_vault_secret_name = optional(string)
    shared_access_policy_name                      = optional(string)
    system_property_columns                        = optional(map(string))
    serialization = object({
      encoding        = optional(string)
      field_delimiter = optional(string)
      format          = optional(string)
      type            = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        (v.shared_access_policy_key_key_vault_id == null) == (v.shared_access_policy_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both shared_access_policy_key_key_vault_id and shared_access_policy_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        length(v.stream_analytics_job_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        length(v.topic_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        length(v.servicebus_namespace) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        v.shared_access_policy_key == null || (length(v.shared_access_policy_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        v.shared_access_policy_name == null || (length(v.shared_access_policy_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        v.property_columns == null || (alltrue([for x in v.property_columns : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        v.system_property_columns == null || (alltrue([for x in v.system_property_columns : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        contains(["Avro", "Csv", "Json", "Parquet"], v.serialization.type)
      )
    ])
    error_message = "must be one of: \"Avro\", \"Csv\", \"Json\", \"Parquet\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        v.serialization.field_delimiter == null || (contains([" ", ",", "\t", "|", ";"], v.serialization.field_delimiter))
      )
    ])
    error_message = "must be one of: \" \", \",\", \"\\t\", \"|\", \";\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        v.serialization.encoding == null || (contains(["UTF8"], v.serialization.encoding))
      )
    ])
    error_message = "must be one of: \"UTF8\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        v.serialization.format == null || (contains(["Array", "LineSeparated"], v.serialization.format))
      )
    ])
    error_message = "must be one of: \"Array\", \"LineSeparated\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_servicebus_topics : (
        v.authentication_mode == null || (contains(["Msi", "ConnectionString"], v.authentication_mode))
      )
    ])
    error_message = "must be one of: \"Msi\", \"ConnectionString\""
  }
}

