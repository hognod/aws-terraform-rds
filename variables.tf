################################################################################
# DB Subnet Groups
################################################################################

variable "subnet_group_names" {
  description = <<-EOF
    List of DB subnet group names.
    Example: ["mysql-subnet-group", "postgres-subnet-group"]
  EOF
  type        = list(string)
  default     = []
}

variable "subnet_group_descriptions" {
  description = <<-EOF
    List of descriptions for DB subnet groups.
    Example: ["MySQL subnet group", "PostgreSQL subnet group"]
  EOF
  type        = list(string)
  default     = []
}

variable "subnet_group_subnet_ids" {
  description = <<-EOF
    Map of subnet group names to list of subnet IDs.
    Example: {
      "mysql-subnet-group" = ["subnet-0123456789abcdef0", "subnet-0123456789abcdef1"]
    }
  EOF
  type        = map(list(string))
  default     = {}
}

variable "subnet_group_tags" {
  description = <<-EOF
    Map of subnet group names to additional tags.
    Example: {
      "mysql-subnet-group" = { Service = "mysql" }
    }
  EOF
  type        = map(map(string))
  default     = {}
}

################################################################################
# DB Parameter Groups
################################################################################

variable "parameter_group_names" {
  description = <<-EOF
    List of DB parameter group names.
    Example: ["mysql-params", "postgres-params"]
  EOF
  type        = list(string)
  default     = []
}

variable "parameter_group_families" {
  description = <<-EOF
    List of DB parameter group families.
    Example: ["mysql8.0", "postgres15"]
  EOF
  type        = list(string)
  default     = []
}

variable "parameter_group_descriptions" {
  description = <<-EOF
    List of descriptions for DB parameter groups.
    Example: ["MySQL parameter group", "PostgreSQL parameter group"]
  EOF
  type        = list(string)
  default     = []
}

variable "parameter_group_parameters" {
  description = <<-EOF
    Map of parameter group names to list of parameters.
    Example: {
      "mysql-params" = [
        { name = "character_set_server", value = "utf8mb4" }
      ]
    }
  EOF
  type = map(list(object({
    name         = string
    value        = string
    apply_method = optional(string, "immediate")
  })))
  default = {}
}

variable "parameter_group_tags" {
  description = <<-EOF
    Map of parameter group names to additional tags.
    Example: {
      "mysql-params" = { Service = "mysql" }
    }
  EOF
  type        = map(map(string))
  default     = {}
}

################################################################################
# DB Option Groups
################################################################################

variable "option_group_names" {
  description = <<-EOF
    List of DB option group names.
    Example: ["mysql-options"]
  EOF
  type        = list(string)
  default     = []
}

variable "option_group_engine_names" {
  description = <<-EOF
    List of engine names for option groups.
    Example: ["mysql"]
  EOF
  type        = list(string)
  default     = []
}

variable "option_group_major_engine_versions" {
  description = <<-EOF
    List of major engine versions for option groups.
    Example: ["8.0"]
  EOF
  type        = list(string)
  default     = []
}

variable "option_group_descriptions" {
  description = <<-EOF
    List of descriptions for option groups.
    Example: ["MySQL option group"]
  EOF
  type        = list(string)
  default     = []
}

variable "option_group_options" {
  description = <<-EOF
    Map of option group names to list of options.
    Example: {
      "mysql-options" = [
        {
          option_name = "MARIADB_AUDIT_PLUGIN"
          option_settings = [
            { name = "SERVER_AUDIT_EVENTS", value = "CONNECT" }
          ]
        }
      ]
    }
  EOF
  type = map(list(object({
    option_name                    = string
    port                           = optional(number)
    version                        = optional(string)
    db_security_group_memberships  = optional(list(string))
    vpc_security_group_memberships = optional(list(string))
    option_settings = optional(list(object({
      name  = string
      value = string
    })), [])
  })))
  default = {}
}

variable "option_group_tags" {
  description = <<-EOF
    Map of option group names to additional tags.
    Example: {
      "mysql-options" = { Service = "mysql" }
    }
  EOF
  type        = map(map(string))
  default     = {}
}

################################################################################
# DB Instances
################################################################################

variable "instance_names" {
  description = <<-EOF
    List of DB instance identifiers.
    Example: ["my-mysql", "my-postgres"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_engines" {
  description = <<-EOF
    List of database engines.
    Valid values: "mysql", "postgres", "mariadb", "oracle-ee", "oracle-se2", "sqlserver-ee", "sqlserver-se", "sqlserver-ex", "sqlserver-web"
    Example: ["mysql", "postgres"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_engine_versions" {
  description = <<-EOF
    List of database engine versions.
    Example: ["8.0.35", "15.4"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_classes" {
  description = <<-EOF
    List of DB instance classes.
    Example: ["db.t3.micro", "db.r6g.large"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_allocated_storages" {
  description = <<-EOF
    List of allocated storage sizes in GB.
    Example: [20, 100]
  EOF
  type        = list(number)
  default     = []
}

variable "instance_max_allocated_storages" {
  description = <<-EOF
    List of max allocated storage sizes in GB for autoscaling.
    Example: [100, 500]
  EOF
  type        = list(number)
  default     = []
}

variable "instance_storage_types" {
  description = <<-EOF
    List of storage types.
    Valid values: "standard", "gp2", "gp3", "io1", "io2"
    Example: ["gp3", "gp3"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_storage_iops" {
  description = <<-EOF
    List of provisioned IOPS (for io1/io2/gp3).
    Example: [3000, 12000]
  EOF
  type        = list(number)
  default     = []
}

variable "instance_storage_throughputs" {
  description = <<-EOF
    List of storage throughput in MiBps (for gp3).
    Example: [125, 500]
  EOF
  type        = list(number)
  default     = []
}

variable "instance_storage_encrypted" {
  description = <<-EOF
    List of storage encryption enabled values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_kms_key_ids" {
  description = <<-EOF
    List of KMS key IDs for storage encryption.
    Example: ["arn:aws:kms:...", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_db_names" {
  description = <<-EOF
    List of database names to create.
    Example: ["mydb", "appdb"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_usernames" {
  description = <<-EOF
    List of master usernames.
    Example: ["admin", "dbadmin"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_passwords" {
  description = <<-EOF
    List of master passwords.
    Example: ["password123", "password456"]
  EOF
  type        = list(string)
  default     = []
  sensitive   = true
}

variable "instance_manage_master_user_passwords" {
  description = <<-EOF
    List of manage master user password values (use Secrets Manager).
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_master_user_secret_kms_key_ids" {
  description = <<-EOF
    List of KMS key IDs for master user secret encryption.
    Example: ["arn:aws:kms:...", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_ports" {
  description = <<-EOF
    List of database ports.
    Example: [3306, 5432]
  EOF
  type        = list(number)
  default     = []
}

variable "instance_parameter_group_names" {
  description = <<-EOF
    List of parameter group names.
    Example: ["mysql-params", "postgres-params"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_option_group_names" {
  description = <<-EOF
    List of option group names.
    Example: ["mysql-options", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_subnet_group_names" {
  description = <<-EOF
    List of subnet group names.
    Example: ["mysql-subnet-group", "postgres-subnet-group"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_security_group_ids" {
  description = <<-EOF
    Map of instance names to list of security group IDs.
    Example: {
      "my-mysql" = ["sg-0123456789abcdef0"]
    }
  EOF
  type        = map(list(string))
  default     = {}
}

variable "instance_publicly_accessible" {
  description = <<-EOF
    List of publicly accessible values.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_multi_az" {
  description = <<-EOF
    List of multi-AZ deployment values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_availability_zones" {
  description = <<-EOF
    List of availability zones.
    Example: ["ap-northeast-2a", "ap-northeast-2c"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_backup_retention_periods" {
  description = <<-EOF
    List of backup retention periods in days.
    Example: [7, 14]
  EOF
  type        = list(number)
  default     = []
}

variable "instance_backup_windows" {
  description = <<-EOF
    List of backup windows.
    Example: ["03:00-04:00", "03:00-04:00"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_maintenance_windows" {
  description = <<-EOF
    List of maintenance windows.
    Example: ["sun:04:00-sun:05:00", "sun:04:00-sun:05:00"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_auto_minor_version_upgrades" {
  description = <<-EOF
    List of auto minor version upgrade values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_allow_major_version_upgrades" {
  description = <<-EOF
    List of allow major version upgrade values.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_apply_immediately" {
  description = <<-EOF
    List of apply immediately values.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_deletion_protections" {
  description = <<-EOF
    List of deletion protection values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_skip_final_snapshots" {
  description = <<-EOF
    List of skip final snapshot values.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_final_snapshot_identifiers" {
  description = <<-EOF
    List of final snapshot identifiers.
    Example: ["my-mysql-final", "my-postgres-final"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_copy_tags_to_snapshots" {
  description = <<-EOF
    List of copy tags to snapshot values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_enabled_cloudwatch_logs_exports" {
  description = <<-EOF
    Map of instance names to list of log types to export.
    Example: {
      "my-mysql" = ["audit", "error", "general", "slowquery"]
    }
  EOF
  type        = map(list(string))
  default     = {}
}

variable "instance_performance_insights_enabled" {
  description = <<-EOF
    List of Performance Insights enabled values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_performance_insights_retention_periods" {
  description = <<-EOF
    List of Performance Insights retention periods in days.
    Example: [7, 7]
  EOF
  type        = list(number)
  default     = []
}

variable "instance_performance_insights_kms_key_ids" {
  description = <<-EOF
    List of KMS key IDs for Performance Insights.
    Example: ["arn:aws:kms:...", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_monitoring_intervals" {
  description = <<-EOF
    List of enhanced monitoring intervals in seconds.
    Valid values: 0, 1, 5, 10, 15, 30, 60
    Example: [60, 60]
  EOF
  type        = list(number)
  default     = []
}

variable "instance_monitoring_role_arns" {
  description = <<-EOF
    List of IAM role ARNs for enhanced monitoring.
    Example: ["arn:aws:iam::123456789012:role/rds-monitoring-role", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_iam_database_authentication_enabled" {
  description = <<-EOF
    List of IAM database authentication enabled values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "instance_ca_cert_identifiers" {
  description = <<-EOF
    List of CA certificate identifiers.
    Example: ["rds-ca-rsa2048-g1", "rds-ca-rsa2048-g1"]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_license_models" {
  description = <<-EOF
    List of license models (for Oracle/SQL Server).
    Valid values: "license-included", "bring-your-own-license"
    Example: ["license-included", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_snapshot_identifiers" {
  description = <<-EOF
    List of snapshot identifiers to restore from.
    Example: ["my-snapshot", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_replicate_source_dbs" {
  description = <<-EOF
    List of source DB instance identifiers for read replicas.
    Example: ["my-mysql", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "instance_tags" {
  description = <<-EOF
    Map of instance names to additional tags.
    Example: {
      "my-mysql" = { Service = "mysql" }
    }
  EOF
  type        = map(map(string))
  default     = {}
}

################################################################################
# Aurora Clusters
################################################################################

variable "cluster_names" {
  description = <<-EOF
    List of Aurora cluster identifiers.
    Example: ["my-aurora-mysql", "my-aurora-postgres"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_engines" {
  description = <<-EOF
    List of Aurora cluster engines.
    Valid values: "aurora-mysql", "aurora-postgresql"
    Example: ["aurora-mysql", "aurora-postgresql"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_engine_modes" {
  description = <<-EOF
    List of Aurora cluster engine modes.
    Valid values: "provisioned", "serverless"
    Example: ["provisioned", "provisioned"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_engine_versions" {
  description = <<-EOF
    List of Aurora cluster engine versions.
    Example: ["8.0.mysql_aurora.3.04.0", "15.4"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_db_names" {
  description = <<-EOF
    List of database names for clusters.
    Example: ["mydb", "appdb"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_master_usernames" {
  description = <<-EOF
    List of master usernames for clusters.
    Example: ["admin", "dbadmin"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_master_passwords" {
  description = <<-EOF
    List of master passwords for clusters.
    Example: ["password123", "password456"]
  EOF
  type        = list(string)
  default     = []
  sensitive   = true
}

variable "cluster_manage_master_user_passwords" {
  description = <<-EOF
    List of manage master user password values (use Secrets Manager).
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_master_user_secret_kms_key_ids" {
  description = <<-EOF
    List of KMS key IDs for master user secret encryption.
    Example: ["arn:aws:kms:...", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_ports" {
  description = <<-EOF
    List of database ports for clusters.
    Example: [3306, 5432]
  EOF
  type        = list(number)
  default     = []
}

variable "cluster_parameter_group_names" {
  description = <<-EOF
    List of cluster parameter group names.
    Example: ["aurora-mysql-params", "aurora-postgres-params"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_db_instance_parameter_group_names" {
  description = <<-EOF
    List of DB instance parameter group names for cluster instances.
    Example: ["aurora-mysql-instance-params", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_subnet_group_names" {
  description = <<-EOF
    List of subnet group names for clusters.
    Example: ["aurora-subnet-group", "aurora-subnet-group"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_security_group_ids" {
  description = <<-EOF
    Map of cluster names to list of security group IDs.
    Example: {
      "my-aurora-mysql" = ["sg-0123456789abcdef0"]
    }
  EOF
  type        = map(list(string))
  default     = {}
}

variable "cluster_storage_encrypted" {
  description = <<-EOF
    List of storage encryption enabled values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_kms_key_ids" {
  description = <<-EOF
    List of KMS key IDs for storage encryption.
    Example: ["arn:aws:kms:...", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_backup_retention_periods" {
  description = <<-EOF
    List of backup retention periods in days.
    Example: [7, 14]
  EOF
  type        = list(number)
  default     = []
}

variable "cluster_preferred_backup_windows" {
  description = <<-EOF
    List of preferred backup windows.
    Example: ["03:00-04:00", "03:00-04:00"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_preferred_maintenance_windows" {
  description = <<-EOF
    List of preferred maintenance windows.
    Example: ["sun:04:00-sun:05:00", "sun:04:00-sun:05:00"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_deletion_protections" {
  description = <<-EOF
    List of deletion protection values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_skip_final_snapshots" {
  description = <<-EOF
    List of skip final snapshot values.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_final_snapshot_identifiers" {
  description = <<-EOF
    List of final snapshot identifiers.
    Example: ["my-aurora-final", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_copy_tags_to_snapshots" {
  description = <<-EOF
    List of copy tags to snapshot values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_enabled_cloudwatch_logs_exports" {
  description = <<-EOF
    Map of cluster names to list of log types to export.
    Example: {
      "my-aurora-mysql" = ["audit", "error", "general", "slowquery"]
    }
  EOF
  type        = map(list(string))
  default     = {}
}

variable "cluster_iam_database_authentication_enabled" {
  description = <<-EOF
    List of IAM database authentication enabled values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_apply_immediately" {
  description = <<-EOF
    List of apply immediately values.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_allow_major_version_upgrades" {
  description = <<-EOF
    List of allow major version upgrade values.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_availability_zones" {
  description = <<-EOF
    Map of cluster names to list of availability zones.
    Example: {
      "my-aurora-mysql" = ["ap-northeast-2a", "ap-northeast-2c"]
    }
  EOF
  type        = map(list(string))
  default     = {}
}

variable "cluster_serverlessv2_scaling_configurations" {
  description = <<-EOF
    Map of cluster names to serverless v2 scaling configurations.
    Example: {
      "my-aurora-mysql" = {
        min_capacity = 0.5
        max_capacity = 16
      }
    }
  EOF
  type = map(object({
    min_capacity = number
    max_capacity = number
  }))
  default = {}
}

variable "cluster_tags" {
  description = <<-EOF
    Map of cluster names to additional tags.
    Example: {
      "my-aurora-mysql" = { Service = "aurora" }
    }
  EOF
  type        = map(map(string))
  default     = {}
}

################################################################################
# Aurora Cluster Instances
################################################################################

variable "cluster_instance_names" {
  description = <<-EOF
    List of Aurora cluster instance identifiers.
    Example: ["my-aurora-mysql-1", "my-aurora-mysql-2"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_instance_cluster_names" {
  description = <<-EOF
    List of cluster names for each instance.
    Example: ["my-aurora-mysql", "my-aurora-mysql"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_instance_classes" {
  description = <<-EOF
    List of instance classes for cluster instances.
    Example: ["db.r6g.large", "db.r6g.large"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_instance_availability_zones" {
  description = <<-EOF
    List of availability zones for cluster instances.
    Example: ["ap-northeast-2a", "ap-northeast-2c"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_instance_publicly_accessible" {
  description = <<-EOF
    List of publicly accessible values for cluster instances.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_instance_promotion_tiers" {
  description = <<-EOF
    List of promotion tiers for cluster instances.
    Example: [1, 2]
  EOF
  type        = list(number)
  default     = []
}

variable "cluster_instance_auto_minor_version_upgrades" {
  description = <<-EOF
    List of auto minor version upgrade values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_instance_apply_immediately" {
  description = <<-EOF
    List of apply immediately values for cluster instances.
    Example: [false, false]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_instance_performance_insights_enabled" {
  description = <<-EOF
    List of Performance Insights enabled values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_instance_performance_insights_retention_periods" {
  description = <<-EOF
    List of Performance Insights retention periods in days.
    Example: [7, 7]
  EOF
  type        = list(number)
  default     = []
}

variable "cluster_instance_performance_insights_kms_key_ids" {
  description = <<-EOF
    List of KMS key IDs for Performance Insights.
    Example: ["arn:aws:kms:...", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_instance_monitoring_intervals" {
  description = <<-EOF
    List of enhanced monitoring intervals in seconds.
    Example: [60, 60]
  EOF
  type        = list(number)
  default     = []
}

variable "cluster_instance_monitoring_role_arns" {
  description = <<-EOF
    List of IAM role ARNs for enhanced monitoring.
    Example: ["arn:aws:iam::123456789012:role/rds-monitoring-role", ""]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_instance_ca_cert_identifiers" {
  description = <<-EOF
    List of CA certificate identifiers.
    Example: ["rds-ca-rsa2048-g1", "rds-ca-rsa2048-g1"]
  EOF
  type        = list(string)
  default     = []
}

variable "cluster_instance_copy_tags_to_snapshots" {
  description = <<-EOF
    List of copy tags to snapshot values.
    Example: [true, true]
  EOF
  type        = list(bool)
  default     = []
}

variable "cluster_instance_tags" {
  description = <<-EOF
    Map of cluster instance names to additional tags.
    Example: {
      "my-aurora-mysql-1" = { Role = "writer" }
    }
  EOF
  type        = map(map(string))
  default     = {}
}

################################################################################
# Common
################################################################################

variable "tags" {
  description = <<-EOF
    Tags to apply to all resources.
    Example: {
      Environment = "dev"
      Project     = "my-project"
      ManagedBy   = "terraform"
    }
  EOF
  type        = map(string)
  default     = {}
}
