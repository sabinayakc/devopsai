# Security group for Aurora: allow PostgreSQL (5432) only from the EKS nodes.
resource "aws_security_group" "aurora" {
  name_prefix = "${var.name_prefix}-aurora-"
  description = "Aurora access from EKS worker nodes only"
  vpc_id      = module.vpc.vpc_id

  tags = {
    Name = "${var.name_prefix}-aurora-sg"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_security_group_rule" "aurora_from_eks_nodes" {
  type                     = "ingress"
  description              = "PostgreSQL from EKS worker nodes"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = aws_security_group.aurora.id
  source_security_group_id = module.eks.node_security_group_id
}

module "aurora" {
  source  = "terraform-aws-modules/rds-aurora/aws"
  version = "~> 9.10"

  name              = "${var.name_prefix}-aurora"
  engine            = "aurora-postgresql"
  engine_mode       = "provisioned"
  engine_version    = var.aurora_engine_version
  database_name     = var.db_name
  master_username   = var.db_master_username
  master_password   = var.db_master_password
  storage_encrypted = true

  # Manage the master password with the variable, not Secrets Manager auto-gen.
  manage_master_user_password = false

  # Serverless v2 scaling configuration.
  serverlessv2_scaling_configuration = {
    min_capacity = var.aurora_min_capacity
    max_capacity = var.aurora_max_capacity
  }

  # Single writer instance, both running on the serverless v2 class.
  instance_class = "db.serverless"
  instances = {
    writer = {}
  }

  # Networking: private subnets, restricted security group.
  vpc_id                 = module.vpc.vpc_id
  subnets                = module.vpc.private_subnets
  create_db_subnet_group = true
  create_security_group  = false
  vpc_security_group_ids = [aws_security_group.aurora.id]

  # Development-friendly settings.
  skip_final_snapshot = true
  apply_immediately   = true

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}
