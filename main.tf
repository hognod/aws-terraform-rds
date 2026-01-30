################################################################################
# DB Subnet Groups
################################################################################

resource "aws_db_subnet_group" "main" {
  for_each = local.subnet_groups

  name        = each.key
  description = each.value.description
  subnet_ids  = each.value.subnet_ids

  tags = merge(
    var.tags,
    each.value.tags,
    {
      Name = each.key
    }
  )
}

################################################################################
# DB Parameter Groups
################################################################################

resource "aws_db_parameter_group" "main" {
  for_each = local.parameter_groups

  name        = each.key
  family      = each.value.family
  description = each.value.description

  dynamic "parameter" {
    for_each = each.value.parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }

  tags = merge(
    var.tags,
    each.value.tags,
    {
      Name = each.key
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

################################################################################
# DB Option Groups
################################################################################

resource "aws_db_option_group" "main" {
  for_each = local.option_groups

  name                     = each.key
  engine_name              = each.value.engine_name
  major_engine_version     = each.value.major_engine_version
  option_group_description = each.value.description

  dynamic "option" {
    for_each = each.value.options
    content {
      option_name                    = option.value.option_name
      port                           = option.value.port
      version                        = option.value.version
      db_security_group_memberships  = option.value.db_security_group_memberships
      vpc_security_group_memberships = option.value.vpc_security_group_memberships

      dynamic "option_settings" {
        for_each = option.value.option_settings
        content {
          name  = option_settings.value.name
          value = option_settings.value.value
        }
      }
    }
  }

  tags = merge(
    var.tags,
    each.value.tags,
    {
      Name = each.key
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

################################################################################
# DB Instances
################################################################################

resource "aws_db_instance" "main" {
  for_each = local.instances

  identifier = each.key

  engine         = each.value.engine
  engine_version = each.value.engine_version
  instance_class = each.value.instance_class

  allocated_storage     = each.value.allocated_storage
  max_allocated_storage = each.value.max_allocated_storage
  storage_type          = each.value.storage_type
  iops                  = each.value.iops
  storage_throughput    = each.value.storage_throughput
  storage_encrypted     = each.value.storage_encrypted
  kms_key_id            = each.value.kms_key_id

  db_name  = each.value.db_name
  username = each.value.replicate_source_db == null ? each.value.username : null
  password = each.value.replicate_source_db == null && each.value.manage_master_user_password != true ? each.value.password : null

  manage_master_user_password   = each.value.replicate_source_db == null ? each.value.manage_master_user_password : null
  master_user_secret_kms_key_id = each.value.replicate_source_db == null && each.value.manage_master_user_password == true ? each.value.master_user_secret_kms_key_id : null

  port = each.value.port

  parameter_group_name = each.value.parameter_group_name != null ? (
    contains(var.parameter_group_names, each.value.parameter_group_name) ?
    aws_db_parameter_group.main[each.value.parameter_group_name].name :
    each.value.parameter_group_name
  ) : null

  option_group_name = each.value.option_group_name != null ? (
    contains(var.option_group_names, each.value.option_group_name) ?
    aws_db_option_group.main[each.value.option_group_name].name :
    each.value.option_group_name
  ) : null

  db_subnet_group_name = each.value.db_subnet_group_name != null ? (
    contains(var.subnet_group_names, each.value.db_subnet_group_name) ?
    aws_db_subnet_group.main[each.value.db_subnet_group_name].name :
    each.value.db_subnet_group_name
  ) : null

  vpc_security_group_ids = each.value.vpc_security_group_ids
  publicly_accessible    = each.value.publicly_accessible
  multi_az               = each.value.multi_az
  availability_zone      = each.value.availability_zone

  backup_retention_period = each.value.backup_retention_period
  backup_window           = each.value.backup_window
  maintenance_window      = each.value.maintenance_window

  auto_minor_version_upgrade  = each.value.auto_minor_version_upgrade
  allow_major_version_upgrade = each.value.allow_major_version_upgrade
  apply_immediately           = each.value.apply_immediately

  deletion_protection       = each.value.deletion_protection
  skip_final_snapshot       = each.value.skip_final_snapshot
  final_snapshot_identifier = each.value.final_snapshot_identifier
  copy_tags_to_snapshot     = each.value.copy_tags_to_snapshot

  enabled_cloudwatch_logs_exports = each.value.enabled_cloudwatch_logs_exports

  performance_insights_enabled          = each.value.performance_insights_enabled
  performance_insights_retention_period = each.value.performance_insights_enabled ? each.value.performance_insights_retention_period : null
  performance_insights_kms_key_id       = each.value.performance_insights_enabled ? each.value.performance_insights_kms_key_id : null

  monitoring_interval = each.value.monitoring_interval
  monitoring_role_arn = each.value.monitoring_interval > 0 ? each.value.monitoring_role_arn : null

  iam_database_authentication_enabled = each.value.iam_database_authentication_enabled
  ca_cert_identifier                  = each.value.ca_cert_identifier
  license_model                       = each.value.license_model

  snapshot_identifier   = each.value.snapshot_identifier
  replicate_source_db   = each.value.replicate_source_db

  tags = merge(
    var.tags,
    each.value.tags,
    {
      Name = each.key
    }
  )
}

################################################################################
# Aurora Clusters
################################################################################

resource "aws_rds_cluster" "main" {
  for_each = local.clusters

  cluster_identifier = each.key

  engine         = each.value.engine
  engine_mode    = each.value.engine_mode
  engine_version = each.value.engine_version

  database_name   = each.value.database_name
  master_username = each.value.master_username
  master_password = each.value.manage_master_user_password != true ? each.value.master_password : null

  manage_master_user_password   = each.value.manage_master_user_password
  master_user_secret_kms_key_id = each.value.manage_master_user_password == true ? each.value.master_user_secret_kms_key_id : null

  port = each.value.port

  db_cluster_parameter_group_name = each.value.db_cluster_parameter_group_name != null ? (
    contains(var.parameter_group_names, each.value.db_cluster_parameter_group_name) ?
    aws_db_parameter_group.main[each.value.db_cluster_parameter_group_name].name :
    each.value.db_cluster_parameter_group_name
  ) : null

  db_instance_parameter_group_name = each.value.db_instance_parameter_group_name

  db_subnet_group_name = each.value.db_subnet_group_name != null ? (
    contains(var.subnet_group_names, each.value.db_subnet_group_name) ?
    aws_db_subnet_group.main[each.value.db_subnet_group_name].name :
    each.value.db_subnet_group_name
  ) : null

  vpc_security_group_ids = each.value.vpc_security_group_ids
  availability_zones     = each.value.availability_zones

  storage_encrypted = each.value.storage_encrypted
  kms_key_id        = each.value.kms_key_id

  backup_retention_period      = each.value.backup_retention_period
  preferred_backup_window      = each.value.preferred_backup_window
  preferred_maintenance_window = each.value.preferred_maintenance_window

  deletion_protection       = each.value.deletion_protection
  skip_final_snapshot       = each.value.skip_final_snapshot
  final_snapshot_identifier = each.value.final_snapshot_identifier
  copy_tags_to_snapshot     = each.value.copy_tags_to_snapshot

  enabled_cloudwatch_logs_exports = each.value.enabled_cloudwatch_logs_exports

  iam_database_authentication_enabled = each.value.iam_database_authentication_enabled
  apply_immediately                   = each.value.apply_immediately
  allow_major_version_upgrade         = each.value.allow_major_version_upgrade

  dynamic "serverlessv2_scaling_configuration" {
    for_each = each.value.serverlessv2_scaling_configuration != null ? [each.value.serverlessv2_scaling_configuration] : []
    content {
      min_capacity = serverlessv2_scaling_configuration.value.min_capacity
      max_capacity = serverlessv2_scaling_configuration.value.max_capacity
    }
  }

  tags = merge(
    var.tags,
    each.value.tags,
    {
      Name = each.key
    }
  )
}

################################################################################
# Aurora Cluster Instances
################################################################################

resource "aws_rds_cluster_instance" "main" {
  for_each = local.cluster_instances

  identifier = each.key

  cluster_identifier = contains(var.cluster_names, each.value.cluster_identifier) ? aws_rds_cluster.main[each.value.cluster_identifier].id : each.value.cluster_identifier
  engine             = contains(var.cluster_names, each.value.cluster_identifier) ? aws_rds_cluster.main[each.value.cluster_identifier].engine : null
  engine_version     = contains(var.cluster_names, each.value.cluster_identifier) ? aws_rds_cluster.main[each.value.cluster_identifier].engine_version : null

  instance_class       = each.value.instance_class
  availability_zone    = each.value.availability_zone
  publicly_accessible  = each.value.publicly_accessible
  promotion_tier       = each.value.promotion_tier

  auto_minor_version_upgrade = each.value.auto_minor_version_upgrade
  apply_immediately          = each.value.apply_immediately

  performance_insights_enabled          = each.value.performance_insights_enabled
  performance_insights_retention_period = each.value.performance_insights_enabled ? each.value.performance_insights_retention_period : null
  performance_insights_kms_key_id       = each.value.performance_insights_enabled ? each.value.performance_insights_kms_key_id : null

  monitoring_interval = each.value.monitoring_interval
  monitoring_role_arn = each.value.monitoring_interval > 0 ? each.value.monitoring_role_arn : null

  ca_cert_identifier    = each.value.ca_cert_identifier
  copy_tags_to_snapshot = each.value.copy_tags_to_snapshot

  tags = merge(
    var.tags,
    each.value.tags,
    {
      Name = each.key
    }
  )
}
