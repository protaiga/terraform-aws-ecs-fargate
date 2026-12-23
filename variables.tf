variable "project" {
  description = "プロジェクト名（リソース名の接頭辞）"
  type        = string
  default     = "sample-app"
}

variable "environment" {
  description = "環境名（dev / stg / prod など）"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWSリージョン"
  type        = string
  default     = "ap-northeast-1"
}

variable "vpc_cidr" {
  description = "VPCのCIDRブロック"
  type        = string
  default     = "10.0.0.0/16"
}

variable "container_image" {
  description = "ECSタスクで実行するコンテナイメージ"
  type        = string
  default     = "nginx:stable-alpine"
}

variable "container_port" {
  description = "コンテナの待ち受けポート"
  type        = number
  default     = 80
}

variable "task_cpu" {
  description = "FargateタスクのCPUユニット"
  type        = number
  default     = 256
}

variable "task_memory" {
  description = "Fargateタスクのメモリ（MiB）"
  type        = number
  default     = 512
}

variable "desired_count" {
  description = "ECSサービスの希望タスク数"
  type        = number
  default     = 2
}

variable "enable_nat" {
  description = "NAT Gatewayを作成するか（プライベートサブネットからの外部通信に必要）"
  type        = bool
  default     = true
}

variable "enable_rds" {
  description = "RDS PostgreSQLを作成するか"
  type        = bool
  default     = false
}

variable "db_password" {
  description = "RDSマスターパスワード（enable_rds = true の場合のみ必要）"
  type        = string
  default     = null
  sensitive   = true
}
