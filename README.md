# terraform-aws-rds

AWS RDS를 생성하고 관리하는 Terraform 모듈입니다.

## 포함된 리소스

- DB Subnet Groups
- DB Parameter Groups
- DB Option Groups
- DB Instances (MySQL, PostgreSQL, MariaDB, Oracle, SQL Server)
- Aurora Clusters
- Aurora Cluster Instances

## 사용법

### MySQL 기본 사용 예시

```hcl
module "mysql" {
  source = "git::http://gitlab.mas-cloud.io/terraform/terraform-aws-rds.git"

  # Subnet Group
  subnet_group_names = ["mysql-subnet-group"]
  subnet_group_subnet_ids = {
    "mysql-subnet-group" = ["subnet-0123456789abcdef0", "subnet-0123456789abcdef1"]
  }

  # Parameter Group
  parameter_group_names    = ["mysql-params"]
  parameter_group_families = ["mysql8.0"]
  parameter_group_parameters = {
    "mysql-params" = [
      { name = "character_set_server", value = "utf8mb4" },
      { name = "collation_server", value = "utf8mb4_unicode_ci" }
    ]
  }

  # DB Instance
  instance_names              = ["my-mysql"]
  instance_engines            = ["mysql"]
  instance_engine_versions    = ["8.0.35"]
  instance_classes            = ["db.t3.micro"]
  instance_allocated_storages = [20]
  instance_storage_types      = ["gp3"]
  instance_storage_encrypted  = [true]
  instance_db_names           = ["mydb"]
  instance_usernames          = ["admin"]
  instance_manage_master_user_passwords = [true]
  instance_parameter_group_names = ["mysql-params"]
  instance_subnet_group_names    = ["mysql-subnet-group"]
  instance_multi_az              = [true]
  instance_backup_retention_periods = [7]

  instance_security_group_ids = {
    "my-mysql" = ["sg-0123456789abcdef0"]
  }

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### PostgreSQL 설정 예시

```hcl
module "postgres" {
  source = "git::http://gitlab.mas-cloud.io/terraform/terraform-aws-rds.git"

  # Subnet Group
  subnet_group_names = ["postgres-subnet-group"]
  subnet_group_subnet_ids = {
    "postgres-subnet-group" = ["subnet-0123456789abcdef0", "subnet-0123456789abcdef1"]
  }

  # Parameter Group
  parameter_group_names    = ["postgres-params"]
  parameter_group_families = ["postgres15"]

  # DB Instance
  instance_names              = ["my-postgres"]
  instance_engines            = ["postgres"]
  instance_engine_versions    = ["15.4"]
  instance_classes            = ["db.t3.medium"]
  instance_allocated_storages = [50]
  instance_max_allocated_storages = [200]
  instance_storage_types      = ["gp3"]
  instance_storage_encrypted  = [true]
  instance_db_names           = ["appdb"]
  instance_usernames          = ["dbadmin"]
  instance_manage_master_user_passwords = [true]
  instance_parameter_group_names = ["postgres-params"]
  instance_subnet_group_names    = ["postgres-subnet-group"]
  instance_multi_az              = [true]
  instance_backup_retention_periods = [14]
  instance_performance_insights_enabled = [true]
  instance_performance_insights_retention_periods = [7]

  instance_security_group_ids = {
    "my-postgres" = ["sg-0123456789abcdef0"]
  }

  instance_enabled_cloudwatch_logs_exports = {
    "my-postgres" = ["postgresql", "upgrade"]
  }

  tags = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}
```

### Read Replica 설정 예시

```hcl
module "mysql_with_replica" {
  source = "git::http://gitlab.mas-cloud.io/terraform/terraform-aws-rds.git"

  # Subnet Group
  subnet_group_names = ["mysql-subnet-group"]
  subnet_group_subnet_ids = {
    "mysql-subnet-group" = ["subnet-0123456789abcdef0", "subnet-0123456789abcdef1"]
  }

  # Parameter Group
  parameter_group_names    = ["mysql-params"]
  parameter_group_families = ["mysql8.0"]

  # DB Instances (Primary + Replica)
  instance_names              = ["my-mysql-primary", "my-mysql-replica"]
  instance_engines            = ["mysql", "mysql"]
  instance_engine_versions    = ["8.0.35", "8.0.35"]
  instance_classes            = ["db.r6g.large", "db.r6g.large"]
  instance_allocated_storages = [100, 100]
  instance_storage_types      = ["gp3", "gp3"]
  instance_storage_encrypted  = [true, true]
  instance_db_names           = ["mydb", ""]
  instance_usernames          = ["admin", ""]
  instance_manage_master_user_passwords = [true, false]
  instance_parameter_group_names = ["mysql-params", "mysql-params"]
  instance_subnet_group_names    = ["mysql-subnet-group", "mysql-subnet-group"]
  instance_multi_az              = [true, false]
  instance_availability_zones    = ["", "ap-northeast-2c"]
  instance_replicate_source_dbs  = ["", "my-mysql-primary"]

  instance_security_group_ids = {
    "my-mysql-primary" = ["sg-0123456789abcdef0"]
    "my-mysql-replica" = ["sg-0123456789abcdef0"]
  }

  tags = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}
```

### Aurora PostgreSQL 설정 예시

```hcl
module "aurora_postgres" {
  source = "git::http://gitlab.mas-cloud.io/terraform/terraform-aws-rds.git"

  # Subnet Group
  subnet_group_names = ["aurora-subnet-group"]
  subnet_group_subnet_ids = {
    "aurora-subnet-group" = ["subnet-0123456789abcdef0", "subnet-0123456789abcdef1"]
  }

  # Parameter Group (Cluster)
  parameter_group_names    = ["aurora-postgres-params"]
  parameter_group_families = ["aurora-postgresql15"]

  # Aurora Cluster
  cluster_names           = ["my-aurora-postgres"]
  cluster_engines         = ["aurora-postgresql"]
  cluster_engine_versions = ["15.4"]
  cluster_db_names        = ["mydb"]
  cluster_master_usernames = ["dbadmin"]
  cluster_manage_master_user_passwords = [true]
  cluster_parameter_group_names = ["aurora-postgres-params"]
  cluster_subnet_group_names    = ["aurora-subnet-group"]
  cluster_storage_encrypted     = [true]
  cluster_backup_retention_periods = [7]

  cluster_security_group_ids = {
    "my-aurora-postgres" = ["sg-0123456789abcdef0"]
  }

  cluster_enabled_cloudwatch_logs_exports = {
    "my-aurora-postgres" = ["postgresql"]
  }

  # Aurora Cluster Instances
  cluster_instance_names         = ["my-aurora-postgres-1", "my-aurora-postgres-2"]
  cluster_instance_cluster_names = ["my-aurora-postgres", "my-aurora-postgres"]
  cluster_instance_classes       = ["db.r6g.large", "db.r6g.large"]
  cluster_instance_availability_zones = ["ap-northeast-2a", "ap-northeast-2c"]
  cluster_instance_promotion_tiers    = [1, 2]
  cluster_instance_performance_insights_enabled = [true, true]

  tags = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}
```

### Aurora Serverless v2 설정 예시

```hcl
module "aurora_serverless" {
  source = "git::http://gitlab.mas-cloud.io/terraform/terraform-aws-rds.git"

  # Subnet Group
  subnet_group_names = ["aurora-subnet-group"]
  subnet_group_subnet_ids = {
    "aurora-subnet-group" = ["subnet-0123456789abcdef0", "subnet-0123456789abcdef1"]
  }

  # Aurora Cluster (Serverless v2)
  cluster_names           = ["my-aurora-serverless"]
  cluster_engines         = ["aurora-mysql"]
  cluster_engine_modes    = ["provisioned"]
  cluster_engine_versions = ["8.0.mysql_aurora.3.04.0"]
  cluster_db_names        = ["mydb"]
  cluster_master_usernames = ["admin"]
  cluster_manage_master_user_passwords = [true]
  cluster_subnet_group_names = ["aurora-subnet-group"]
  cluster_storage_encrypted  = [true]

  cluster_security_group_ids = {
    "my-aurora-serverless" = ["sg-0123456789abcdef0"]
  }

  cluster_serverlessv2_scaling_configurations = {
    "my-aurora-serverless" = {
      min_capacity = 0.5
      max_capacity = 16
    }
  }

  # Aurora Cluster Instances (Serverless v2)
  cluster_instance_names         = ["my-aurora-serverless-1"]
  cluster_instance_cluster_names = ["my-aurora-serverless"]
  cluster_instance_classes       = ["db.serverless"]

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

## Inputs

### DB Subnet Groups

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| subnet_group_names | Subnet Group 이름 목록 | `list(string)` | `[]` | no |
| subnet_group_descriptions | Subnet Group 설명 목록 | `list(string)` | `[]` | no |
| subnet_group_subnet_ids | Subnet Group별 Subnet ID 맵 | `map(list(string))` | `{}` | no |
| subnet_group_tags | Subnet Group별 추가 태그 | `map(map(string))` | `{}` | no |

### DB Parameter Groups

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| parameter_group_names | Parameter Group 이름 목록 | `list(string)` | `[]` | no |
| parameter_group_families | Parameter Group 패밀리 목록 | `list(string)` | `[]` | no |
| parameter_group_descriptions | Parameter Group 설명 목록 | `list(string)` | `[]` | no |
| parameter_group_parameters | Parameter Group별 파라미터 설정 | `map(list(object))` | `{}` | no |
| parameter_group_tags | Parameter Group별 추가 태그 | `map(map(string))` | `{}` | no |

### DB Option Groups

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| option_group_names | Option Group 이름 목록 | `list(string)` | `[]` | no |
| option_group_engine_names | Option Group 엔진 이름 목록 | `list(string)` | `[]` | no |
| option_group_major_engine_versions | Option Group 메이저 엔진 버전 목록 | `list(string)` | `[]` | no |
| option_group_descriptions | Option Group 설명 목록 | `list(string)` | `[]` | no |
| option_group_options | Option Group별 옵션 설정 | `map(list(object))` | `{}` | no |
| option_group_tags | Option Group별 추가 태그 | `map(map(string))` | `{}` | no |

### DB Instances

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| instance_names | DB Instance 식별자 목록 | `list(string)` | `[]` | no |
| instance_engines | 엔진 목록 (mysql, postgres, mariadb, oracle-*, sqlserver-*) | `list(string)` | `[]` | no |
| instance_engine_versions | 엔진 버전 목록 | `list(string)` | `[]` | no |
| instance_classes | 인스턴스 클래스 목록 | `list(string)` | `[]` | no |
| instance_allocated_storages | 할당 스토리지 크기 목록 (GB) | `list(number)` | `[]` | no |
| instance_max_allocated_storages | 최대 할당 스토리지 크기 목록 (GB) | `list(number)` | `[]` | no |
| instance_storage_types | 스토리지 타입 목록 | `list(string)` | `[]` | no |
| instance_storage_iops | 프로비저닝 IOPS 목록 | `list(number)` | `[]` | no |
| instance_storage_throughputs | 스토리지 처리량 목록 (MiBps) | `list(number)` | `[]` | no |
| instance_storage_encrypted | 스토리지 암호화 활성화 목록 | `list(bool)` | `[]` | no |
| instance_kms_key_ids | KMS 키 ID 목록 | `list(string)` | `[]` | no |
| instance_db_names | 데이터베이스 이름 목록 | `list(string)` | `[]` | no |
| instance_usernames | 마스터 사용자 이름 목록 | `list(string)` | `[]` | no |
| instance_passwords | 마스터 비밀번호 목록 | `list(string)` | `[]` | no |
| instance_manage_master_user_passwords | Secrets Manager 비밀번호 관리 활성화 목록 | `list(bool)` | `[]` | no |
| instance_ports | 포트 목록 | `list(number)` | `[]` | no |
| instance_parameter_group_names | Parameter Group 이름 목록 | `list(string)` | `[]` | no |
| instance_option_group_names | Option Group 이름 목록 | `list(string)` | `[]` | no |
| instance_subnet_group_names | Subnet Group 이름 목록 | `list(string)` | `[]` | no |
| instance_security_group_ids | Instance별 Security Group ID 맵 | `map(list(string))` | `{}` | no |
| instance_publicly_accessible | 퍼블릭 접근 활성화 목록 | `list(bool)` | `[]` | no |
| instance_multi_az | Multi-AZ 활성화 목록 | `list(bool)` | `[]` | no |
| instance_availability_zones | 가용 영역 목록 | `list(string)` | `[]` | no |
| instance_backup_retention_periods | 백업 보존 기간 목록 (일) | `list(number)` | `[]` | no |
| instance_backup_windows | 백업 윈도우 목록 | `list(string)` | `[]` | no |
| instance_maintenance_windows | 유지보수 윈도우 목록 | `list(string)` | `[]` | no |
| instance_auto_minor_version_upgrades | 자동 마이너 버전 업그레이드 목록 | `list(bool)` | `[]` | no |
| instance_deletion_protections | 삭제 보호 활성화 목록 | `list(bool)` | `[]` | no |
| instance_skip_final_snapshots | 최종 스냅샷 건너뛰기 목록 | `list(bool)` | `[]` | no |
| instance_final_snapshot_identifiers | 최종 스냅샷 식별자 목록 | `list(string)` | `[]` | no |
| instance_enabled_cloudwatch_logs_exports | Instance별 CloudWatch Logs 내보내기 설정 | `map(list(string))` | `{}` | no |
| instance_performance_insights_enabled | Performance Insights 활성화 목록 | `list(bool)` | `[]` | no |
| instance_monitoring_intervals | 향상된 모니터링 간격 목록 (초) | `list(number)` | `[]` | no |
| instance_monitoring_role_arns | 모니터링 IAM 역할 ARN 목록 | `list(string)` | `[]` | no |
| instance_replicate_source_dbs | 읽기 복제본 소스 DB 목록 | `list(string)` | `[]` | no |
| instance_tags | Instance별 추가 태그 | `map(map(string))` | `{}` | no |

### Aurora Clusters

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| cluster_names | Aurora Cluster 식별자 목록 | `list(string)` | `[]` | no |
| cluster_engines | 엔진 목록 (aurora-mysql, aurora-postgresql) | `list(string)` | `[]` | no |
| cluster_engine_modes | 엔진 모드 목록 (provisioned, serverless) | `list(string)` | `[]` | no |
| cluster_engine_versions | 엔진 버전 목록 | `list(string)` | `[]` | no |
| cluster_db_names | 데이터베이스 이름 목록 | `list(string)` | `[]` | no |
| cluster_master_usernames | 마스터 사용자 이름 목록 | `list(string)` | `[]` | no |
| cluster_master_passwords | 마스터 비밀번호 목록 | `list(string)` | `[]` | no |
| cluster_manage_master_user_passwords | Secrets Manager 비밀번호 관리 활성화 목록 | `list(bool)` | `[]` | no |
| cluster_ports | 포트 목록 | `list(number)` | `[]` | no |
| cluster_parameter_group_names | Cluster Parameter Group 이름 목록 | `list(string)` | `[]` | no |
| cluster_subnet_group_names | Subnet Group 이름 목록 | `list(string)` | `[]` | no |
| cluster_security_group_ids | Cluster별 Security Group ID 맵 | `map(list(string))` | `{}` | no |
| cluster_storage_encrypted | 스토리지 암호화 활성화 목록 | `list(bool)` | `[]` | no |
| cluster_backup_retention_periods | 백업 보존 기간 목록 (일) | `list(number)` | `[]` | no |
| cluster_deletion_protections | 삭제 보호 활성화 목록 | `list(bool)` | `[]` | no |
| cluster_enabled_cloudwatch_logs_exports | Cluster별 CloudWatch Logs 내보내기 설정 | `map(list(string))` | `{}` | no |
| cluster_serverlessv2_scaling_configurations | Cluster별 Serverless v2 스케일링 설정 | `map(object)` | `{}` | no |
| cluster_tags | Cluster별 추가 태그 | `map(map(string))` | `{}` | no |

### Aurora Cluster Instances

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| cluster_instance_names | Cluster Instance 식별자 목록 | `list(string)` | `[]` | no |
| cluster_instance_cluster_names | 각 인스턴스가 속할 Cluster 이름 목록 | `list(string)` | `[]` | no |
| cluster_instance_classes | 인스턴스 클래스 목록 | `list(string)` | `[]` | no |
| cluster_instance_availability_zones | 가용 영역 목록 | `list(string)` | `[]` | no |
| cluster_instance_publicly_accessible | 퍼블릭 접근 활성화 목록 | `list(bool)` | `[]` | no |
| cluster_instance_promotion_tiers | 프로모션 티어 목록 | `list(number)` | `[]` | no |
| cluster_instance_performance_insights_enabled | Performance Insights 활성화 목록 | `list(bool)` | `[]` | no |
| cluster_instance_monitoring_intervals | 향상된 모니터링 간격 목록 (초) | `list(number)` | `[]` | no |
| cluster_instance_tags | Cluster Instance별 추가 태그 | `map(map(string))` | `{}` | no |

### Common

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| tags | 모든 리소스에 적용할 태그 | `map(string)` | `{}` | no |

## Outputs

### DB Subnet Groups

| Name | Description |
|------|-------------|
| subnet_group_names | Subnet Group 이름별 실제 이름 맵 |
| subnet_group_ids | Subnet Group 이름별 ID 맵 |
| subnet_group_arns | Subnet Group 이름별 ARN 맵 |

### DB Parameter Groups

| Name | Description |
|------|-------------|
| parameter_group_names | Parameter Group 이름별 실제 이름 맵 |
| parameter_group_ids | Parameter Group 이름별 ID 맵 |
| parameter_group_arns | Parameter Group 이름별 ARN 맵 |

### DB Option Groups

| Name | Description |
|------|-------------|
| option_group_names | Option Group 이름별 실제 이름 맵 |
| option_group_ids | Option Group 이름별 ID 맵 |
| option_group_arns | Option Group 이름별 ARN 맵 |

### DB Instances

| Name | Description |
|------|-------------|
| instance_ids | Instance 이름별 ID 맵 |
| instance_arns | Instance 이름별 ARN 맵 |
| instance_addresses | Instance 이름별 주소 맵 |
| instance_endpoints | Instance 이름별 엔드포인트 맵 |
| instance_ports | Instance 이름별 포트 맵 |
| instance_hosted_zone_ids | Instance 이름별 Hosted Zone ID 맵 |
| instance_resource_ids | Instance 이름별 리소스 ID 맵 |
| instance_master_user_secrets | Instance 이름별 마스터 사용자 시크릿 ARN 맵 |

### Aurora Clusters

| Name | Description |
|------|-------------|
| cluster_ids | Cluster 이름별 ID 맵 |
| cluster_arns | Cluster 이름별 ARN 맵 |
| cluster_endpoints | Cluster 이름별 Writer 엔드포인트 맵 |
| cluster_reader_endpoints | Cluster 이름별 Reader 엔드포인트 맵 |
| cluster_ports | Cluster 이름별 포트 맵 |
| cluster_hosted_zone_ids | Cluster 이름별 Hosted Zone ID 맵 |
| cluster_resource_ids | Cluster 이름별 리소스 ID 맵 |
| cluster_master_user_secrets | Cluster 이름별 마스터 사용자 시크릿 ARN 맵 |
| cluster_engine_version_actual | Cluster 이름별 실제 엔진 버전 맵 |

### Aurora Cluster Instances

| Name | Description |
|------|-------------|
| cluster_instance_ids | Cluster Instance 이름별 ID 맵 |
| cluster_instance_arns | Cluster Instance 이름별 ARN 맵 |
| cluster_instance_endpoints | Cluster Instance 이름별 엔드포인트 맵 |
| cluster_instance_ports | Cluster Instance 이름별 포트 맵 |
| cluster_instance_writers | Cluster Instance 이름별 Writer 여부 맵 |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0.0 |
| aws | >= 5.0.0 |
