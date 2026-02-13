# GCP to AWS Service Mapping

This document maps the GCP services used in the original GKE project to their AWS equivalents.

## Service Mapping

| Component          | GCP (Original)               | AWS (This Project)                   |
|--------------------|------------------------------|--------------------------------------|
| Kubernetes         | GKE (Google Kubernetes Engine)| EKS (Elastic Kubernetes Service)     |
| Container Registry | Artifact Registry            | ECR (Elastic Container Registry)     |
| CI/CD Pipeline     | Cloud Build                  | CodePipeline + CodeBuild             |
| Source Repository   | Cloud Source Repositories    | CodeCommit                           |
| VPC Network        | VPC Network                  | VPC + Subnets + NAT Gateway          |
| Load Balancer      | GCE Load Balancer            | NLB / ALB (via annotations)          |
| IAM                | Service Accounts             | IAM Roles + IRSA                     |
| CLI                | gcloud CLI                   | aws CLI + eksctl                     |
| IaC                | Terraform                    | Terraform                            |
| Secrets            | K8s Secrets                  | AWS Secrets Manager + K8s Secrets    |
| Monitoring         | Cloud Monitoring             | CloudWatch Container Insights        |
| DNS                | Cloud DNS                    | Route 53                             |

## Key Differences

### Authentication
- **GCP**: `gcloud auth login` + `gcloud container clusters get-credentials`
- **AWS**: `aws configure` + `aws eks update-kubeconfig`

### Container Registry Login
- **GCP**: `gcloud auth configure-docker us-central1-docker.pkg.dev`
- **AWS**: `aws ecr get-login-password | docker login --username AWS --password-stdin`

### Node Configuration
- **GCP**: Machine types (e2-medium), preemptible nodes
- **AWS**: Instance types (t3.medium), Spot instances

### Load Balancer
- **GCP**: Automatically provisions GCE LB for `type: LoadBalancer`
- **AWS**: Uses NLB/ALB via service annotations (`service.beta.kubernetes.io/aws-load-balancer-type`)

### IAM for Pods
- **GCP**: Workload Identity (GKE SA → GCP SA binding)
- **AWS**: IRSA (K8s SA → IAM Role via OIDC)

### CI/CD
- **GCP**: Single `cloudbuild.yaml` handles build + deploy
- **AWS**: CodePipeline orchestrates Source → CodeBuild stages

### Cost
- **GCP**: No control plane cost (GKE Autopilot free tier)
- **AWS**: $0.10/hr (~$73/mo) for EKS control plane + node costs
