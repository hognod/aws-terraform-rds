locals {
  ################################################################################
  # DB Subnet Groups
  ################################################################################

  subnet_groups = {
    for idx, name in var.subnet_group_names : name => {
      description = length(var.subnet_group_descriptions) > idx ? var.subnet_group_descriptions[idx] : "Managed by Terraform"
      subnet_ids  = lookup(var.subnet_group_subnet_ids, name, [])
      tags        = lookup(var.subnet_group_tags, name, {})
    }
  }

  ################################################################################
  # DB Parameter Groups
  ################################################################################

  parameter_groups = {
    for idx, name in var.parameter_group_names : name => {
      family      = var.parameter_group_families[idx]
      description = length(var.parameter_group_descriptions) > idx ? var.parameter_group_descriptions[idx] : "Managed by Terraform"
      parameters  = lookup(var.parameter_group_parameters, name, [])
      tags        = lookup(var.parameter_group_tags, name, {})
    }
  }

  ################################################################################
  # DB Option Groups
  ################################################################################

  option_groups = {
    for idx, name in var.option_group_names : name => {
      engine_name          = var.option_group_engine_names[idx]
      major_engine_version = var.option_group_major_engine_versions[idx]
      description          = length(var.option_group_descriptions) > idx ? var.option_group_descriptions[idx] : "Managed by Terraform"
      options              = lookup(var.option_group_options, name, [])
      tags                 = lookup(var.option_group_tags, name, {})
    }
  }

  ################################################################################
  # DB Instances
  ################################################################################

  instances = {
    for idx, name in var.instance_names : name => {
      engine                                = var.instance_engines[idx]
      engine_version                        = length(var.instance_engine_versions) > idx ? var.instance_engine_versions[idx] : null
      instance_class                        = var.instance_classes[idx]
      allocated_storage                     = var.instance_allocated_storages[idx]
      max_allocated_storage                 = length(var.instance_max_allocated_storages) > idx ? var.instance_max_allocated_storages[idx] : null
      storage_type                          = length(var.instance_storage_types) > idx ? var.instance_storage_types[idx] : "gp3"
      iops                                  = length(var.instance_storage_iops) > idx ? var.instance_storage_iops[idx] : null
      storage_throughput                    = length(var.instance_storage_throughputs) > idx ? var.instance_storage_throughputs[idx] : null
      storage_encrypted                     = length(var.instance_storage_encrypted) > idx ? var.instance_storage_encrypted[idx] : true
      kms_key_id                            = length(var.instance_kms_key_ids) > idx ? (var.instance_kms_key_ids[idx] != "" ? var.instance_kms_key_ids[idx] : null) : null
      db_name                               = length(var.instance_db_names) > idx ? (var.instance_db_names[idx] != "" ? var.instance_db_names[idx] : null) : null
      username                              = length(var.instance_usernames) > idx ? var.instance_usernames[idx] : null
      password                              = length(var.instance_passwords) > idx ? (var.instance_passwords[idx] != "" ? var.instance_passwords[idx] : null) : null
      manage_master_user_password           = length(var.instance_manage_master_user_passwords) > idx ? var.instance_manage_master_user_passwords[idx] : null
      master_user_secret_kms_key_id         = length(var.instance_master_user_secret_kms_key_ids) > idx ? (var.instance_master_user_secret_kms_key_ids[idx] != "" ? var.instance_master_user_secret_kms_key_ids[idx] : null) : null
      port                                  = length(var.instance_ports) > idx ? var.instance_ports[idx] : null
      parameter_group_name                  = length(var.instance_parameter_group_names) > idx ? var.instance_parameter_group_names[idx] : null
      option_group_name                     = length(var.instance_option_group_names) > idx ? (var.instance_option_group_names[idx] != "" ? var.instance_option_group_names[idx] : null) : null
      db_subnet_group_name                  = length(var.instance_subnet_group_names) > idx ? var.instance_subnet_group_names[idx] : null
      vpc_security_group_ids                = lookup(var.instance_security_group_ids, name, [])
      publicly_accessible                   = length(var.instance_publicly_accessible) > idx ? var.instance_publicly_accessible[idx] : false
      multi_az                              = length(var.instance_multi_az) > idx ? var.instance_multi_az[idx] : false
      availability_zone                     = length(var.instance_availability_zones) > idx ? (var.instance_availability_zones[idx] != "" ? var.instance_availability_zones[idx] : null) : null
      backup_retention_period               = length(var.instance_backup_retention_periods) > idx ? var.instance_backup_retention_periods[idx] : 7
      backup_window                         = length(var.instance_backup_windows) > idx ? (var.instance_backup_windows[idx] != "" ? var.instance_backup_windows[idx] : null) : null
      maintenance_window                    = length(var.instance_maintenance_windows) > idx ? (var.instance_maintenance_windows[idx] != "" ? var.instance_maintenance_windows[idx] : null) : null
      auto_minor_version_upgrade            = length(var.instance_auto_minor_version_upgrades) > idx ? var.instance_auto_minor_version_upgrades[idx] : true
      allow_major_version_upgrade           = length(var.instance_allow_major_version_upgrades) > idx ? var.instance_allow_major_version_upgrades[idx] : false
      apply_immediately                     = length(var.instance_apply_immediately) > idx ? var.instance_apply_immediately[idx] : false
      deletion_protection                   = length(var.instance_deletion_protections) > idx ? var.instance_deletion_protections[idx] : true
      skip_final_snapshot                   = length(var.instance_skip_final_snapshots) > idx ? var.instance_skip_final_snapshots[idx] : false
      final_snapshot_identifier             = length(var.instance_final_snapshot_identifiers) > idx ? (var.instance_final_snapshot_identifiers[idx] != "" ? var.instance_final_snapshot_identifiers[idx] : null) : null
      copy_tags_to_snapshot                 = length(var.instance_copy_tags_to_snapshots) > idx ? var.instance_copy_tags_to_snapshots[idx] : true
      enabled_cloudwatch_logs_exports       = lookup(var.instance_enabled_cloudwatch_logs_exports, name, null)
      performance_insights_enabled          = length(var.instance_performance_insights_enabled) > idx ? var.instance_performance_insights_enabled[idx] : false
      performance_insights_retention_period = length(var.instance_performance_insights_retention_periods) > idx ? var.instance_performance_insights_retention_periods[idx] : null
      performance_insights_kms_key_id       = length(var.instance_performance_insights_kms_key_ids) > idx ? (var.instance_performance_insights_kms_key_ids[idx] != "" ? var.instance_performance_insights_kms_key_ids[idx] : null) : null
      monitoring_interval                   = length(var.instance_monitoring_intervals) > idx ? var.instance_monitoring_intervals[idx] : 0
      monitoring_role_arn                   = length(var.instance_monitoring_role_arns) > idx ? (var.instance_monitoring_role_arns[idx] != "" ? var.instance_monitoring_role_arns[idx] : null) : null
      iam_database_authentication_enabled   = length(var.instance_iam_database_authentication_enabled) > idx ? var.instance_iam_database_authentication_enabled[idx] : false
      ca_cert_identifier                    = length(var.instance_ca_cert_identifiers) > idx ? (var.instance_ca_cert_identifiers[idx] != "" ? var.instance_ca_cert_identifiers[idx] : null) : null
      license_model                         = length(var.instance_license_models) > idx ? (var.instance_license_models[idx] != "" ? var.instance_license_models[idx] : null) : null
      snapshot_identifier                   = length(var.instance_snapshot_identifiers) > idx ? (var.instance_snapshot_identifiers[idx] != "" ? var.instance_snapshot_identifiers[idx] : null) : null
      replicate_source_db                   = length(var.instance_replicate_source_dbs) > idx ? (var.instance_replicate_source_dbs[idx] != "" ? var.instance_replicate_source_dbs[idx] : null) : null
      tags                                  = lookup(var.instance_tags, name, {})
    }
  }

  ################################################################################
  # Aurora Clusters
  ################################################################################

  clusters = {
    for idx, name in var.cluster_names : name => {
      engine                              = var.cluster_engines[idx]
      engine_mode                         = length(var.cluster_engine_modes) > idx ? var.cluster_engine_modes[idx] : "provisioned"
      engine_version                      = length(var.cluster_engine_versions) > idx ? var.cluster_engine_versions[idx] : null
      database_name                       = length(var.cluster_db_names) > idx ? (var.cluster_db_names[idx] != "" ? var.cluster_db_names[idx] : null) : null
      master_username                     = length(var.cluster_master_usernames) > idx ? var.cluster_master_usernames[idx] : null
      master_password                     = length(var.cluster_master_passwords) > idx ? (var.cluster_master_passwords[idx] != "" ? var.cluster_master_passwords[idx] : null) : null
      manage_master_user_password         = length(var.cluster_manage_master_user_passwords) > idx ? var.cluster_manage_master_user_passwords[idx] : null
      master_user_secret_kms_key_id       = length(var.cluster_master_user_secret_kms_key_ids) > idx ? (var.cluster_master_user_secret_kms_key_ids[idx] != "" ? var.cluster_master_user_secret_kms_key_ids[idx] : null) : null
      port                                = length(var.cluster_ports) > idx ? var.cluster_ports[idx] : null
      db_cluster_parameter_group_name     = length(var.cluster_parameter_group_names) > idx ? var.cluster_parameter_group_names[idx] : null
      db_instance_parameter_group_name    = length(var.cluster_db_instance_parameter_group_names) > idx ? (var.cluster_db_instance_parameter_group_names[idx] != "" ? var.cluster_db_instance_parameter_group_names[idx] : null) : null
      db_subnet_group_name                = length(var.cluster_subnet_group_names) > idx ? var.cluster_subnet_group_names[idx] : null
      vpc_security_group_ids              = lookup(var.cluster_security_group_ids, name, [])
      storage_encrypted                   = length(var.cluster_storage_encrypted) > idx ? var.cluster_storage_encrypted[idx] : true
      kms_key_id                          = length(var.cluster_kms_key_ids) > idx ? (var.cluster_kms_key_ids[idx] != "" ? var.cluster_kms_key_ids[idx] : null) : null
      backup_retention_period             = length(var.cluster_backup_retention_periods) > idx ? var.cluster_backup_retention_periods[idx] : 7
      preferred_backup_window             = length(var.cluster_preferred_backup_windows) > idx ? (var.cluster_preferred_backup_windows[idx] != "" ? var.cluster_preferred_backup_windows[idx] : null) : null
      preferred_maintenance_window        = length(var.cluster_preferred_maintenance_windows) > idx ? (var.cluster_preferred_maintenance_windows[idx] != "" ? var.cluster_preferred_maintenance_windows[idx] : null) : null
      deletion_protection                 = length(var.cluster_deletion_protections) > idx ? var.cluster_deletion_protections[idx] : true
      skip_final_snapshot                 = length(var.cluster_skip_final_snapshots) > idx ? var.cluster_skip_final_snapshots[idx] : false
      final_snapshot_identifier           = length(var.cluster_final_snapshot_identifiers) > idx ? (var.cluster_final_snapshot_identifiers[idx] != "" ? var.cluster_final_snapshot_identifiers[idx] : null) : null
      copy_tags_to_snapshot               = length(var.cluster_copy_tags_to_snapshots) > idx ? var.cluster_copy_tags_to_snapshots[idx] : true
      enabled_cloudwatch_logs_exports     = lookup(var.cluster_enabled_cloudwatch_logs_exports, name, null)
      iam_database_authentication_enabled = length(var.cluster_iam_database_authentication_enabled) > idx ? var.cluster_iam_database_authentication_enabled[idx] : false
      apply_immediately                   = length(var.cluster_apply_immediately) > idx ? var.cluster_apply_immediately[idx] : false
      allow_major_version_upgrade         = length(var.cluster_allow_major_version_upgrades) > idx ? var.cluster_allow_major_version_upgrades[idx] : false
      availability_zones                  = lookup(var.cluster_availability_zones, name, null)
      serverlessv2_scaling_configuration  = lookup(var.cluster_serverlessv2_scaling_configurations, name, null)
      tags                                = lookup(var.cluster_tags, name, {})
    }
  }

  ################################################################################
  # Aurora Cluster Instances
  ################################################################################

  cluster_instances = {
    for idx, name in var.cluster_instance_names : name => {
      cluster_identifier                    = var.cluster_instance_cluster_names[idx]
      instance_class                        = var.cluster_instance_classes[idx]
      availability_zone                     = length(var.cluster_instance_availability_zones) > idx ? (var.cluster_instance_availability_zones[idx] != "" ? var.cluster_instance_availability_zones[idx] : null) : null
      publicly_accessible                   = length(var.cluster_instance_publicly_accessible) > idx ? var.cluster_instance_publicly_accessible[idx] : false
      promotion_tier                        = length(var.cluster_instance_promotion_tiers) > idx ? var.cluster_instance_promotion_tiers[idx] : null
      auto_minor_version_upgrade            = length(var.cluster_instance_auto_minor_version_upgrades) > idx ? var.cluster_instance_auto_minor_version_upgrades[idx] : true
      apply_immediately                     = length(var.cluster_instance_apply_immediately) > idx ? var.cluster_instance_apply_immediately[idx] : false
      performance_insights_enabled          = length(var.cluster_instance_performance_insights_enabled) > idx ? var.cluster_instance_performance_insights_enabled[idx] : false
      performance_insights_retention_period = length(var.cluster_instance_performance_insights_retention_periods) > idx ? var.cluster_instance_performance_insights_retention_periods[idx] : null
      performance_insights_kms_key_id       = length(var.cluster_instance_performance_insights_kms_key_ids) > idx ? (var.cluster_instance_performance_insights_kms_key_ids[idx] != "" ? var.cluster_instance_performance_insights_kms_key_ids[idx] : null) : null
      monitoring_interval                   = length(var.cluster_instance_monitoring_intervals) > idx ? var.cluster_instance_monitoring_intervals[idx] : 0
      monitoring_role_arn                   = length(var.cluster_instance_monitoring_role_arns) > idx ? (var.cluster_instance_monitoring_role_arns[idx] != "" ? var.cluster_instance_monitoring_role_arns[idx] : null) : null
      ca_cert_identifier                    = length(var.cluster_instance_ca_cert_identifiers) > idx ? (var.cluster_instance_ca_cert_identifiers[idx] != "" ? var.cluster_instance_ca_cert_identifiers[idx] : null) : null
      copy_tags_to_snapshot                 = length(var.cluster_instance_copy_tags_to_snapshots) > idx ? var.cluster_instance_copy_tags_to_snapshots[idx] : true
      tags                                  = lookup(var.cluster_instance_tags, name, {})
    }
  }
}
