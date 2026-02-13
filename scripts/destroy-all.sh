#!/bin/bash
# =============================================================================
# Destroy All EKS Microservices Resources
# =============================================================================
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${RED}========================================${NC}"
echo -e "${RED} EKS Microservices - DESTROY ALL        ${NC}"
echo -e "${RED}========================================${NC}"
echo ""
echo -e "${RED}WARNING: This will destroy all resources!${NC}"
read -p "Are you sure? (yes/no): " CONFIRM
if [ "$CONFIRM" != "yes" ]; then
    echo "Aborted."
    exit 0
fi

AWS_REGION="${AWS_REGION:-us-east-1}"
EKS_CLUSTER_NAME="${EKS_CLUSTER_NAME:-eks-microservices-cluster}"

# Step 1: Remove Helm releases
echo -e "${YELLOW}Removing Helm releases...${NC}"
aws eks update-kubeconfig --region ${AWS_REGION} --name ${EKS_CLUSTER_NAME} 2>/dev/null || true

for RELEASE in frontend live-traffic weather calculator; do
    echo "  Uninstalling ${RELEASE}..."
    helm uninstall ${RELEASE} -n microservices 2>/dev/null || true
done

# Step 2: Delete namespace
echo -e "${YELLOW}Deleting microservices namespace...${NC}"
kubectl delete namespace microservices --timeout=120s 2>/dev/null || true

# Step 3: Delete Load Balancers (they can block VPC deletion)
echo -e "${YELLOW}Cleaning up Load Balancers...${NC}"
kubectl get svc --all-namespaces -o json | \
    jq -r '.items[] | select(.spec.type=="LoadBalancer") | .metadata.name + " -n " + .metadata.namespace' | \
    while read svc; do
        kubectl delete svc $svc 2>/dev/null || true
    done
sleep 30

# Step 4: Terraform destroy
echo -e "${YELLOW}Destroying Terraform infrastructure...${NC}"
cd terraform
terraform init -input=false
terraform destroy -auto-approve
cd ..

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} All resources destroyed!                ${NC}"
echo -e "${GREEN}========================================${NC}"
