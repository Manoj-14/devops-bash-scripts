#!/bin/bash

set -euo pipefail

APP_NAME="employee-directory"
IMAGE_REPO="173979906009.dkr.ecr.ap-south-1.amazonaws.com/${APP_NAME}"

TAG="${1:-$(git rev-parse --short HEAD)}"
NAMESPACE="${2:-"staging"}"
DOCKERFILE="${3:-"Dockerfile"}"
REGION="${4:-"ap-south-1"}"

echo "Building the dockerfile..."
docker build -t "${IMAGE_REPO}:${TAG}" -f "$DOCKERFILE" .

echo "Authenticating to ECR"
aws ecr get-login-password --region "$REGION" | docker login --username AWS --password-stdin "$IMAGE_REPO"

echo "Push to ECR"
docker push "${IMAGE_REPO}:${TAG}"

echo "Push to ECR Successfull"