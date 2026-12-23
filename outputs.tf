output "alb_dns_name" {
  description = "ALBのDNS名（ブラウザでアクセスするURL）"
  value       = aws_lb.main.dns_name
}

output "ecs_cluster_name" {
  description = "ECSクラスタ名"
  value       = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  description = "ECSサービス名"
  value       = aws_ecs_service.app.name
}

output "rds_endpoint" {
  description = "RDSエンドポイント（enable_rds = true の場合のみ）"
  value       = var.enable_rds ? aws_db_instance.main[0].endpoint : null
}
