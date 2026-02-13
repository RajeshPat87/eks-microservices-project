#!/bin/bash
# =============================================================================
# Deploy All Services with Helm to EKS
# =============================================================================
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} EKS Microservices - Helm Deploy        ${NC}"
echo -e "${GREEN}========================================${NC}"

# Configuration
AWS_REGION="${AWS_REGION:-us-east-1}"
AWS_ACCOUNT_ID="${AWS_ACCOUNT_ID:-$(aws sts get-caller-identity --query Account --output text)}"
PROJECT_NAME="${PROJECT_NAME:-eks-microservices}"
IMAGE_TAG="${IMAGE_TAG:-latest}"
EKS_CLUSTER_NAME="${EKS_CLUSTER_NAME:-eks-microservices-cluster}"
ECR_BASE="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${PROJECT_NAME}"

echo -e "${YELLOW}Configuration:${NC}"
echo "  Cluster: ${EKS_CLUSTER_NAME}"
echo "  ECR Base: ${ECR_BASE}"
echo "  Image Tag: ${IMAGE_TAG}"
echo ""

# Update kubeconfig
echo -e "${YELLOW}Updating kubeconfig...${NC}"
aws eks update-kubeconfig --region ${AWS_REGION} --name ${EKS_CLUSTER_NAME}

# Create namespace and RBAC
echo -e "${YELLOW}Applying namespace and RBAC...${NC}"
kubectl apply -f kubernetes/namespace-rbac.yaml

# Deploy Calculator
echo -e "${YELLOW}Deploying Calculator Service...${NC}"
helm upgrade --install calculator helm-charts/calculator \
    --namespace microservices \
    --set image.repository=${ECR_BASE}/calculator \
    --set image.tag=${IMAGE_TAG} \
    --wait --timeout 5m
echo -e "${GREEN}✓ Calculator deployed${NC}"

# Deploy Weather
echo -e "${YELLOW}Deploying Weather Service...${NC}"
helm upgrade --install weather helm-charts/weather \
    --namespace microservices \
    --set image.repository=${ECR_BASE}/weather \
    --set image.tag=${IMAGE_TAG} \
    --wait --timeout 5m
echo -e "${GREEN}✓ Weather deployed${NC}"

# Deploy Live Traffic
echo -e "${YELLOW}Deploying Live Traffic Service...${NC}"
helm upgrade --install live-traffic helm-charts/live-traffic \
    --namespace microservices \
    --set image.repository=${ECR_BASE}/live-traffic \
    --set image.tag=${IMAGE_TAG} \
    --wait --timeout 5m
echo -e "${GREEN}✓ Live Traffic deployed${NC}"

# Deploy Frontend
echo -e "${YELLOW}Deploying Frontend...${NC}"
helm upgrade --install frontend helm-charts/frontend \
    --namespace microservices \
    --set image.repository=${ECR_BASE}/frontend \
    --set image.tag=${IMAGE_TAG} \
    --wait --timeout 5m
echo -e "${GREEN}✓ Frontend deployed${NC}"

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} All services deployed successfully!     ${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# Show status
echo -e "${YELLOW}Pod Status:${NC}"
kubectl get pods -n microservices -o wide

echo ""
echo -e "${YELLOW}Service Status:${NC}"
kubectl get svc -n microservices

echo ""
echo -e "${YELLOW}Waiting for Load Balancer...${NC}"
sleep 10
FRONTEND_URL=$(kubectl get svc frontend-service -n microservices -o jsonpath='{.status.loadBalancer.ingress[0].hostname}' 2>/dev/null || echo "pending")
echo -e "${GREEN}Frontend URL: http://${FRONTEND_URL}${NC}"
echo "Default credentials: admin / admin123"
