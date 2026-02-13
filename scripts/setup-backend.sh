#!/bin/bash
# =============================================================================
# Initial Setup Script - Creates S3 backend + DynamoDB for Terraform state
# Run this ONCE before terraform init
# =============================================================================
set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

AWS_REGION="${AWS_REGION:-us-east-1}"
AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
BUCKET_NAME="eks-microservices-tfstate-${AWS_ACCOUNT_ID}"
TABLE_NAME="terraform-locks"

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} EKS Microservices - Initial Setup      ${NC}"
echo -e "${GREEN}========================================${NC}"

# Create S3 bucket for Terraform state
echo -e "${YELLOW}Creating S3 bucket for Terraform state...${NC}"
if aws s3api head-bucket --bucket ${BUCKET_NAME} 2>/dev/null; then
    echo "  Bucket ${BUCKET_NAME} already exists"
else
    aws s3api create-bucket \
        --bucket ${BUCKET_NAME} \
        --region ${AWS_REGION} \
        --create-bucket-configuration LocationConstraint=${AWS_REGION} 2>/dev/null || \
    aws s3api create-bucket \
        --bucket ${BUCKET_NAME} \
        --region ${AWS_REGION}

    aws s3api put-bucket-versioning \
        --bucket ${BUCKET_NAME} \
        --versioning-configuration Status=Enabled

    aws s3api put-bucket-encryption \
        --bucket ${BUCKET_NAME} \
        --server-side-encryption-configuration '{
            "Rules": [{"ApplyServerSideEncryptionByDefault": {"SSEAlgorithm": "AES256"}}]
        }'

    aws s3api put-public-access-block \
        --bucket ${BUCKET_NAME} \
        --public-access-block-configuration '{
            "BlockPublicAcls": true,
            "IgnorePublicAcls": true,
            "BlockPublicPolicy": true,
            "RestrictPublicBuckets": true
        }'
    echo -e "${GREEN}✓ S3 bucket created: ${BUCKET_NAME}${NC}"
fi

# Create DynamoDB table for state locking
echo -e "${YELLOW}Creating DynamoDB table for state locking...${NC}"
if aws dynamodb describe-table --table-name ${TABLE_NAME} --region ${AWS_REGION} 2>/dev/null; then
    echo "  Table ${TABLE_NAME} already exists"
else
    aws dynamodb create-table \
        --table-name ${TABLE_NAME} \
        --attribute-definitions AttributeName=LockID,AttributeType=S \
        --key-schema AttributeName=LockID,KeyType=HASH \
        --billing-mode PAY_PER_REQUEST \
        --region ${AWS_REGION}
    echo -e "${GREEN}✓ DynamoDB table created: ${TABLE_NAME}${NC}"
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} Setup Complete!                         ${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "To use remote state, uncomment the backend block in terraform/main.tf:"
echo ""
echo '  backend "s3" {'
echo "    bucket         = \"${BUCKET_NAME}\""
echo '    key            = "terraform.tfstate"'
echo "    region         = \"${AWS_REGION}\""
echo "    dynamodb_table = \"${TABLE_NAME}\""
echo '    encrypt        = true'
echo '  }'
