#!/bin/bash
# =============================================================================
# Build and Push All Docker Images to ECR
# =============================================================================
set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} EKS Microservices - Build & Push       ${NC}"
echo -e "${GREEN}========================================${NC}"

# Configuration
AWS_REGION="${AWS_REGION:-us-east-1}"
AWS_ACCOUNT_ID="${AWS_ACCOUNT_ID:-$(aws sts get-caller-identity --query Account --output text)}"
PROJECT_NAME="${PROJECT_NAME:-eks-microservices}"
IMAGE_TAG="${IMAGE_TAG:-latest}"
ECR_BASE="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${PROJECT_NAME}"

echo -e "${YELLOW}Configuration:${NC}"
echo "  AWS Account: ${AWS_ACCOUNT_ID}"
echo "  Region: ${AWS_REGION}"
echo "  ECR Base: ${ECR_BASE}"
echo "  Image Tag: ${IMAGE_TAG}"
echo ""

# Login to ECR
echo -e "${YELLOW}Logging in to ECR...${NC}"
aws ecr get-login-password --region ${AWS_REGION} | \
    docker login --username AWS --password-stdin ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com

# Services to build
SERVICES=("calculator" "weather" "live-traffic")

# Build and push microservices
for SERVICE in "${SERVICES[@]}"; do
    echo ""
    echo -e "${YELLOW}Building ${SERVICE}...${NC}"
    cd microservices/${SERVICE}
    
    docker build -t ${ECR_BASE}/${SERVICE}:${IMAGE_TAG} \
                 -t ${ECR_BASE}/${SERVICE}:latest .
    
    echo -e "${YELLOW}Pushing ${SERVICE}...${NC}"
    docker push ${ECR_BASE}/${SERVICE}:${IMAGE_TAG}
    docker push ${ECR_BASE}/${SERVICE}:latest
    
    echo -e "${GREEN}✓ ${SERVICE} built and pushed successfully${NC}"
    cd ../..
done

# Build and push frontend
echo ""
echo -e "${YELLOW}Building frontend...${NC}"
cd frontend

docker build -t ${ECR_BASE}/frontend:${IMAGE_TAG} \
             -t ${ECR_BASE}/frontend:latest .

echo -e "${YELLOW}Pushing frontend...${NC}"
docker push ${ECR_BASE}/frontend:${IMAGE_TAG}
docker push ${ECR_BASE}/frontend:latest

echo -e "${GREEN}✓ frontend built and pushed successfully${NC}"
cd ..

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} All images built and pushed!            ${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Images:"
for SERVICE in "${SERVICES[@]}"; do
    echo "  ${ECR_BASE}/${SERVICE}:${IMAGE_TAG}"
done
echo "  ${ECR_BASE}/frontend:${IMAGE_TAG}"
