#!/bin/bash

# Simple CI/CD Pipeline Deployment Script
# Usage: ./deploy.sh [stack-name] [region]

set -e

# Default values
STACK_NAME=${1:-"simple-cicd-pipeline"}
REGION=${2:-"us-east-1"}

echo "Starting deployment of CloudFormation stack: $STACK_NAME"
echo "Region: $REGION"

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "Error: AWS CLI is not installed. Please install it first."
    exit 1
fi

# Check if user is logged in to AWS
aws sts get-caller-identity > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "Error: AWS credentials not configured. Please run 'aws configure' first."
    exit 1
fi

# Validate CloudFormation template
echo "Validating CloudFormation template..."
aws cloudformation validate-template \
    --template-body file://pipeline-template.yaml \
    --region $REGION

if [ $? -eq 0 ]; then
    echo "Template validation successful!"
else
    echo "Template validation failed!"
    exit 1
fi

# Deploy CloudFormation stack
echo "Deploying CloudFormation stack..."
aws cloudformation deploy \
    --template-file pipeline-template.yaml \
    --stack-name $STACK_NAME \
    --region $REGION \
    --capabilities CAPABILITY_IAM \
    --parameter-overrides \
        RepositoryName=lambda-repo \
        BranchName=main \
        LambdaFunctionName=simple-lambda

if [ $? -eq 0 ]; then
    echo "Stack deployment successful!"
    
    # Get stack outputs
    echo "Stack outputs:"
    aws cloudformation describe-stacks \
        --stack-name $STACK_NAME \
        --region $REGION \
        --query 'Stacks[0].Outputs' \
        --output table
else
    echo "Stack deployment failed!"
    exit 1
fi

echo "Deployment completed successfully!"
echo ""
echo "Next steps:"
echo "1. Clone the CodeCommit repository:"
echo "   git clone codecommit::$REGION://lambda-repo"
echo ""
echo "2. Add your Lambda function code and buildspec.yml"
echo "3. Push changes to trigger the pipeline"
echo ""
echo "Pipeline URL: https://console.aws.amazon.com/codesuite/codepipeline/pipelines/$STACK_NAME-pipeline/view"