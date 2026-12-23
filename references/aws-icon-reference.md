# AWS Architecture Icons Reference (mxgraph.aws4)

Quick-lookup for Draw.io `resIcon` values used in architecture diagrams. All icons use the `mxgraph.aws4` namespace.

## Icon Style Patterns

```
# Resource icon (48x48, label below)
shape=mxgraph.aws4.resourceIcon;resIcon=mxgraph.aws4.<icon_name>

# Product icon (alternative style, some services)
shape=mxgraph.aws4.productIcon;prIcon=mxgraph.aws4.<icon_name>

# Group container (VPC, subnet, region, etc.)
shape=mxgraph.aws4.group;grIcon=mxgraph.aws4.<group_name>
```

## Common Label Style

```
verticalLabelPosition=bottom;align=center;verticalAlign=top;
fontSize=11;fontColor=#232F3E;
```

---

## Compute

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| EC2 | `ec2` | Generic instance |
| EC2 Instance | `instance2` | Specific instance |
| Lambda | `lambda` | Function |
| ECS | `ecs` | Container service |
| EKS | `eks` | Kubernetes |
| Fargate | `fargate` | Serverless containers |
| Auto Scaling | `auto_scaling2` | ASG |
| Elastic Beanstalk | `elastic_beanstalk` | |
| Batch | `batch` | |
| Lightsail | `lightsail` | |
| App Runner | `app_runner` | |

## Containers & Groups

| Group | grIcon Value | Fill Color | Stroke Color |
|-------|-------------|------------|--------------|
| AWS Cloud | `group_aws_cloud_alt` | `#F5F5F5` | `#232F3E` |
| Region | `group_region` | none | `#147EB4` (dashed) |
| VPC | `group_vpc` | `#F2F7EC` | `#248814` |
| Public Subnet | `group_public_subnet` | `#E9F3E6` | `#248814` |
| Private Subnet | `group_private_subnet` | `#E6F2FB` | `#147EB4` |
| Security Group | `group_security_group` | none | `#DD3522` (dashed) |
| Auto Scaling Group | `group_auto_scaling_group` | none | `#ED7100` (dashed) |
| Availability Zone | `group_availability_zone` | none | `#147EB4` |
| Account | `group_account` | none | `#CD2264` |
| Corporate Datacenter | `group_corporate_data_center` | `#E6E6E6` | `#5A6B86` |

## Networking

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| VPC | `vpc` | |
| Internet Gateway | `internet_gateway` | |
| NAT Gateway | `nat_gateway` | |
| Transit Gateway | `transit_gateway` | |
| Direct Connect | `direct_connect` | |
| VPC Endpoint | `endpoint` | Interface/Gateway endpoint |
| Elastic Load Balancing | `elb` | Generic LB |
| Application Load Balancer | `application_load_balancer` | ALB |
| Network Load Balancer | `network_load_balancer` | NLB |
| Gateway Load Balancer | `gateway_load_balancer` | GWLB |
| CloudFront | `cloudfront` | CDN |
| Route 53 | `route_53` | DNS |
| API Gateway | `api_gateway` | |
| Global Accelerator | `global_accelerator` | |
| PrivateLink | `privatelink` | |
| VPN Gateway | `vpn_gateway` | |
| Client VPN | `client_vpn` | |

## Storage

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| S3 | `s3` | Object storage |
| S3 Bucket | `bucket` | Specific bucket |
| EBS | `elastic_block_store` | Block storage |
| EFS | `elastic_file_system` | File storage |
| FSx | `fsx` | Managed file systems |
| FSx for NetApp ONTAP | `fsx_for_netapp_ontap` | |
| FSx for Windows | `fsx_for_windows_file_server` | |
| Storage Gateway | `storage_gateway` | |
| Glacier | `glacier` | Archive |

## Database

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| RDS | `rds` | Generic relational |
| Aurora | `aurora` | MySQL/PostgreSQL compatible |
| DynamoDB | `dynamodb` | NoSQL |
| ElastiCache | `elasticache` | In-memory |
| Redshift | `redshift` | Data warehouse |
| Neptune | `neptune` | Graph |
| DocumentDB | `documentdb` | Document DB |
| Timestream | `timestream` | Time-series |
| MemoryDB | `memorydb` | Redis-compatible |
| Keyspaces | `keyspaces` | Cassandra-compatible |
| QLDB | `qldb` | Ledger |

## Security, Identity & Compliance

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| IAM | `identity_and_access_management` | Identity &amp; access management |
| IAM Role | `role` | Individual role |
| Cognito | `cognito` | User pools |
| KMS | `kms` | Key management |
| Secrets Manager | `secrets_manager` | Secrets |
| Certificate Manager | `certificate_manager` | TLS certs |
| WAF | `waf` | Web app firewall |
| Shield | `shield` | DDoS protection |
| GuardDuty | `guardduty` | Threat detection |
| Inspector | `inspector` | Vulnerability scanning |
| Security Hub | `security_hub` | Central security |
| Macie | `macie` | Data security |
| Firewall Manager | `firewall_manager` | |
| Directory Service | `directory_service` | AD |
| Managed Microsoft AD | `managed_microsoft_ad` | |

## Application Integration

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| SQS | `sqs` | Message queue |
| SNS | `sns` | Pub/sub notifications |
| EventBridge | `eventbridge` | Event bus |
| Step Functions | `step_functions` | Workflow orchestration |
| AppSync | `appsync` | GraphQL |
| MQ | `mq` | Message broker |

## Analytics

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| Kinesis | `kinesis` | Streaming |
| Kinesis Data Firehose | `kinesis_data_firehose` | Delivery |
| Athena | `athena` | SQL queries |
| Glue | `glue` | ETL |
| EMR | `emr` | Hadoop/Spark |
| QuickSight | `quicksight` | BI dashboards |
| Lake Formation | `lake_formation` | Data lake |
| OpenSearch | `opensearch_service` | Search & analytics |

## Management & Governance

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| CloudWatch | `cloudwatch` | Monitoring |
| CloudTrail | `cloudtrail` | Audit logging |
| CloudFormation | `cloudformation` | IaC |
| Systems Manager | `systems_manager` | Operations |
| Config | `config` | Resource compliance |
| Organizations | `organizations` | Multi-account |
| Control Tower | `control_tower` | Landing zone |
| Trusted Advisor | `trusted_advisor` | Best practices |

## Developer Tools

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| CodePipeline | `codepipeline` | CI/CD |
| CodeBuild | `codebuild` | Build |
| CodeDeploy | `codedeploy` | Deploy |
| CodeCommit | `codecommit` | Source control |
| Cloud9 | `cloud9` | IDE |
| Amplify | `amplify` | Frontend build &amp; hosting |

## AI/ML

| Service | resIcon Value | Notes |
|---------|--------------|-------|
| SageMaker | `sagemaker` | ML platform |
| Bedrock | `bedrock` | Foundation models |
| Rekognition | `rekognition` | Image/video analysis |
| Comprehend | `comprehend` | NLP |
| Lex | `lex` | Chatbots |
| Polly | `polly` | Text-to-speech |
| Transcribe | `transcribe` | Speech-to-text |
| Translate | `translate` | Translation |

## General / Other

| Icon | resIcon Value | Notes |
|------|--------------|-------|
| User | `user` | End user / person |
| Users | `users` | Multiple users |
| Client | `client` | Client device |
| Internet | `internet` | Public internet |
| Corporate Data Center | `corporate_data_center` | On-premises |
| Traditional Server | `traditional_server` | Generic server |
| WorkSpaces | `workspaces` | Virtual desktops |

---

## Edge Style Templates

```xml
<!-- Standard data flow (solid, purple for network) -->
<mxCell style="edgeStyle=orthogonalEdgeStyle;rounded=0;strokeColor=#8C4FFF;strokeWidth=2;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=0;entryY=0.5;entryDx=0;entryDy=0;" edge="1" parent="1" source="src_id" target="tgt_id">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>

<!-- Security relationship (dashed, red) -->
<mxCell style="edgeStyle=orthogonalEdgeStyle;rounded=0;strokeColor=#DD3522;strokeWidth=1;dashed=1;exitX=0.5;exitY=0;exitDx=0;exitDy=0;entryX=0.5;entryY=1;entryDx=0;entryDy=0;" edge="1" parent="1" source="src_id" target="tgt_id">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>

<!-- Monitoring (dashed, pink) -->
<mxCell style="edgeStyle=orthogonalEdgeStyle;rounded=0;strokeColor=#E7157B;strokeWidth=1;dashed=1;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" edge="1" parent="1" source="src_id" target="tgt_id">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>

<!-- Green (directory/AD) -->
<mxCell style="edgeStyle=orthogonalEdgeStyle;rounded=0;strokeColor=#248814;strokeWidth=2;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=0;entryY=0.5;entryDx=0;entryDy=0;" edge="1" parent="1" source="src_id" target="tgt_id">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

## Node Style Template

```xml
<!-- Resource icon with label below -->
<mxCell id="node_id" value="Service Name" style="outlineConnect=0;fontColor=#232F3E;gradientColor=none;fillColor=#ED7100;strokeColor=none;dashed=0;verticalLabelPosition=bottom;verticalAlign=top;align=center;html=1;fontSize=11;fontStyle=0;aspect=fixed;pointerEvents=1;shape=mxgraph.aws4.resourceIcon;resIcon=mxgraph.aws4.lambda" vertex="1" parent="container_id">
  <mxGeometry x="100" y="100" width="48" height="48" as="geometry"/>
</mxCell>
```

## Category Fill Colors

These are the standard AWS icon category background colors:

| Category | Fill Color |
|----------|-----------|
| Compute | `#ED7100` |
| Storage | `#3F8624` |
| Database | `#C925D1` |
| Networking | `#8C4FFF` |
| Security | `#DD3522` |
| Analytics | `#8C4FFF` |
| Application Integration | `#E7157B` |
| Management | `#E7157B` |
| Developer Tools | `#C925D1` |
| AI/ML | `#01A88D` |
| General | `#232F3E` |
