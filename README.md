# terraform-aws-ecs-fargate-sample

AWS 上に Web アプリケーションの実行基盤を構築する Terraform サンプルです。
ALB + ECS Fargate を中心に、実務でよく求められる「マルチ AZ・プライベートサブネット配置・最小権限のセキュリティグループ」を最初から組み込んでいます。

## 構成

```
Internet
   │
   ▼
Application Load Balancer（パブリックサブネット × 2AZ）
   │
   ▼
ECS Fargate サービス（プライベートサブネット × 2AZ）
   │
   ▼（任意）
RDS PostgreSQL（プライベートサブネット、enable_rds = true の場合のみ）
```

- VPC / パブリック・プライベートサブネット（2AZ）
- NAT Gateway（`enable_nat` で切り替え可能。コスト削減のため検証時は無効化も可）
- ALB + ターゲットグループ + ヘルスチェック
- ECS Fargate クラスタ / サービス / タスク定義、CloudWatch Logs 連携
- セキュリティグループは「ALB → ECS → RDS」の一方向のみ許可
- RDS PostgreSQL（任意。デフォルト無効）

## 設計のポイント

- **タスクはプライベートサブネットに配置**し、外部から直接到達できない構成にしています。
- **セキュリティグループは参照ベース**で定義し、CIDR の直書きを避けています。
- **タグは provider の default_tags で一元管理**し、コスト配分タグの付け忘れを防ぎます。
- **変数化**により、環境名・イメージ・タスクサイズなどを tfvars で切り替えられます。
- NAT Gateway と RDS はコストに直結するため、変数で明示的に有効化する形にしています。

## 使い方

```bash
cp terraform.tfvars.example terraform.tfvars
# terraform.tfvars を編集（最低限 project / environment を確認）

terraform init
terraform plan
terraform apply
```

デプロイ後、ALB の DNS 名が output されます。

```bash
terraform output alb_dns_name
curl http://$(terraform output -raw alb_dns_name)
```

## 変数

| 変数 | 説明 | デフォルト |
|---|---|---|
| `project` | プロジェクト名（リソース名の接頭辞） | `sample-app` |
| `environment` | 環境名（dev / stg / prod など） | `dev` |
| `aws_region` | リージョン | `ap-northeast-1` |
| `container_image` | コンテナイメージ | `nginx:stable-alpine` |
| `container_port` | コンテナの待ち受けポート | `80` |
| `task_cpu` / `task_memory` | Fargate タスクサイズ | `256` / `512` |
| `desired_count` | タスク数 | `2` |
| `enable_nat` | NAT Gateway を作成するか | `true` |
| `enable_rds` | RDS PostgreSQL を作成するか | `false` |
| `db_password` | RDS パスワード（enable_rds 時のみ） | なし（sensitive） |

## 注意事項

- このサンプルは HTTP（80番）のみです。本番では ACM 証明書を取得し、HTTPS リスナーと HTTP→HTTPS リダイレクトを追加してください。
- `enable_nat = false` の場合、プライベートサブネットのタスクは外部イメージを取得できません。その場合は ECR + VPC エンドポイント構成への変更が必要です。
- RDS を有効化する場合は、パスワードを tfvars に直書きせず、環境変数 `TF_VAR_db_password` や Secrets Manager の利用を推奨します。
- 検証後は `terraform destroy` でリソースを削除し、課金を止めてください。

## 動作確認

- `terraform fmt` / `terraform validate` 済み
- 実環境への apply は利用者の AWS アカウントで行ってください

## ライセンス

MIT
