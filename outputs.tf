################################################################################
# DB Subnet Groups
################################################################################

output "subnet_group_names" {
  description = "Map of DB subnet group names to actual names"
  value       = { for k, v in aws_db_subnet_group.main : k => v.name }
}

output "subnet_group_ids" {
  description = "Map of DB subnet group names to IDs"
  value       = { for k, v in aws_db_subnet_group.main : k => v.id }
}

output "subnet_group_arns" {
  description = "Map of DB subnet group names to ARNs"
  value       = { for k, v in aws_db_subnet_group.main : k => v.arn }
}

################################################################################
# DB Parameter Groups
################################################################################

output "parameter_group_names" {
  description = "Map of DB parameter group names to actual names"
  value       = { for k, v in aws_db_parameter_group.main : k => v.name }
}

output "parameter_group_ids" {
  description = "Map of DB parameter group names to IDs"
  value       = { for k, v in aws_db_parameter_group.main : k => v.id }
}

output "parameter_group_arns" {
  description = "Map of DB parameter group names to ARNs"
  value       = { for k, v in aws_db_parameter_group.main : k => v.arn }
}

################################################################################
# DB Option Groups
################################################################################

output "option_group_names" {
  description = "Map of DB option group names to actual names"
  value       = { for k, v in aws_db_option_group.main : k => v.name }
}

output "option_group_ids" {
  description = "Map of DB option group names to IDs"
  value       = { for k, v in aws_db_option_group.main : k => v.id }
}

output "option_group_arns" {
  description = "Map of DB option group names to ARNs"
  value       = { for k, v in aws_db_option_group.main : k => v.arn }
}

################################################################################
# DB Instances
################################################################################

output "instance_ids" {
  description = "Map of DB instance names to IDs"
  value       = { for k, v in aws_db_instance.main : k => v.id }
}

output "instance_arns" {
  description = "Map of DB instance names to ARNs"
  value       = { for k, v in aws_db_instance.main : k => v.arn }
}

output "instance_addresses" {
  description = "Map of DB instance names to addresses"
  value       = { for k, v in aws_db_instance.main : k => v.address }
}

output "instance_endpoints" {
  description = "Map of DB instance names to endpoints"
  value       = { for k, v in aws_db_instance.main : k => v.endpoint }
}

output "instance_ports" {
  description = "Map of DB instance names to ports"
  value       = { for k, v in aws_db_instance.main : k => v.port }
}

output "instance_hosted_zone_ids" {
  description = "Map of DB instance names to hosted zone IDs"
  value       = { for k, v in aws_db_instance.main : k => v.hosted_zone_id }
}

output "instance_resource_ids" {
  description = "Map of DB instance names to resource IDs"
  value       = { for k, v in aws_db_instance.main : k => v.resource_id }
}

output "instance_master_user_secrets" {
  description = "Map of DB instance names to master user secret ARNs"
  value       = { for k, v in aws_db_instance.main : k => try(v.master_user_secret[0].secret_arn, null) }
}

################################################################################
# Aurora Clusters
################################################################################

output "cluster_ids" {
  description = "Map of Aurora cluster names to IDs"
  value       = { for k, v in aws_rds_cluster.main : k => v.id }
}

output "cluster_arns" {
  description = "Map of Aurora cluster names to ARNs"
  value       = { for k, v in aws_rds_cluster.main : k => v.arn }
}

output "cluster_endpoints" {
  description = "Map of Aurora cluster names to writer endpoints"
  value       = { for k, v in aws_rds_cluster.main : k => v.endpoint }
}

output "cluster_reader_endpoints" {
  description = "Map of Aurora cluster names to reader endpoints"
  value       = { for k, v in aws_rds_cluster.main : k => v.reader_endpoint }
}

output "cluster_ports" {
  description = "Map of Aurora cluster names to ports"
  value       = { for k, v in aws_rds_cluster.main : k => v.port }
}

output "cluster_hosted_zone_ids" {
  description = "Map of Aurora cluster names to hosted zone IDs"
  value       = { for k, v in aws_rds_cluster.main : k => v.hosted_zone_id }
}

output "cluster_resource_ids" {
  description = "Map of Aurora cluster names to resource IDs"
  value       = { for k, v in aws_rds_cluster.main : k => v.cluster_resource_id }
}

output "cluster_master_user_secrets" {
  description = "Map of Aurora cluster names to master user secret ARNs"
  value       = { for k, v in aws_rds_cluster.main : k => try(v.master_user_secret[0].secret_arn, null) }
}

output "cluster_engine_version_actual" {
  description = "Map of Aurora cluster names to actual engine versions"
  value       = { for k, v in aws_rds_cluster.main : k => v.engine_version_actual }
}

################################################################################
# Aurora Cluster Instances
################################################################################

output "cluster_instance_ids" {
  description = "Map of Aurora cluster instance names to IDs"
  value       = { for k, v in aws_rds_cluster_instance.main : k => v.id }
}

output "cluster_instance_arns" {
  description = "Map of Aurora cluster instance names to ARNs"
  value       = { for k, v in aws_rds_cluster_instance.main : k => v.arn }
}

output "cluster_instance_endpoints" {
  description = "Map of Aurora cluster instance names to endpoints"
  value       = { for k, v in aws_rds_cluster_instance.main : k => v.endpoint }
}

output "cluster_instance_ports" {
  description = "Map of Aurora cluster instance names to ports"
  value       = { for k, v in aws_rds_cluster_instance.main : k => v.port }
}

output "cluster_instance_writers" {
  description = "Map of Aurora cluster instance names to writer status"
  value       = { for k, v in aws_rds_cluster_instance.main : k => v.writer }
}
