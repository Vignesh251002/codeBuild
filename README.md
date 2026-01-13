# Simple CI/CD Pipeline with Lambda Function

This project creates a simple CI/CD pipeline using AWS CodePipeline with source and build stages, and deploys a Lambda function.

## Files Overview

- `pipeline-template.yaml` - CloudFormation template for the CI/CD pipeline
- `deploy.sh` - Deployment script to create the infrastructure
- `.env` - Environment configuration file
- `buildspec.yml` - Build specifications for CodeBuild
- `lambda_function.py` - Simple Lambda function source code

## Architecture

The pipeline consists of:
1. **Source Stage**: CodeCommit repository
2. **Build Stage**: CodeBuild project that builds and deploys the Lambda function
3. **Lambda Function**: Simple Python function that returns a greeting

## Prerequisites

1. AWS CLI installed and configured
2. IAM permissions to create:
   - CodeCommit repositories
   - CodePipeline and CodeBuild projects
   - Lambda functions
   - IAM roles and policies
   - S3 buckets

## Deployment Steps

1. **Deploy the infrastructure:**
   ```bash
   chmod +x deploy.sh
   ./deploy.sh [stack-name] [region]
   ```

2. **Clone the CodeCommit repository:**
   ```bash
   git clone codecommit://[region]/[repository-name]
   cd [repository-name]
   ```

3. **Add your code:**
   - Copy `lambda_function.py` and `buildspec.yml` to the repository
   - Commit and push changes:
   ```bash
   git add .
   git commit -m "Initial commit"
   git push origin main
   ```

4. **Monitor the pipeline:**
   - Go to AWS CodePipeline console
   - Watch the pipeline execute the source and build stages

## Configuration

Update the `.env` file with your specific settings:
- AWS region
- Account ID
- Stack and resource names

## Lambda Function

The Lambda function:
- Returns a JSON response with greeting and timestamp
- Includes environment information
- Supports health check endpoint
- Can be tested locally

## Testing

### Local Testing
```bash
python lambda_function.py
```

### AWS Testing
```bash
aws lambda invoke \
    --function-name simple-lambda \
    --payload '{"httpMethod": "GET", "path": "/test"}' \
    response.json
```

## Cleanup

To delete all resources:
```bash
aws cloudformation delete-stack \
    --stack-name [your-stack-name] \
    --region [your-region]
```

## Notes

- The pipeline automatically triggers on code commits to the main branch
- CodeBuild updates the Lambda function code on each successful build
- S3 bucket for artifacts is created with versioning enabled
- IAM roles are created with least privilege permissions
