#!/usr/bin/env bash
# Validate inputs, infer defaults
# Inputs (env): VERSION, DEV_RELEASE, AWS_ACCOUNT, AWS_REGION, AWS_ROLE, AWS_ECR,
#  AWS_CODEARTIFACT_MAVEN, AWS_CODEARTIFACT_NPM, AWS_CODEARTIFACT_DOMAIN, AWS_CODEARTIFACT_REPOSITORY, AWS_S3_BUCKET,
#  GCP_ARTIFACT_REPOSITORY, GCP_PROJECT, GCP_REGION, GCP_SERVICE_ACCOUNT, GCP_WORKLOAD_IDENTITY_PROVIDER
# Outputs: service, aws_s3 (only if s3/ directory exists), codeartifact_repository (only if maven or npm is set),
#  gcp_artifact_registry and gcp_service_account (only if GCP_ARTIFACT_REPOSITORY)
set -eo pipefail

# Validate version: explicit version cannot be used with dev-release=true
if [ -n "$VERSION" ] && [ "$DEV_RELEASE" = "true" ]; then
  echo "Error: explicit version cannot be used with dev-release=true" >&2
  exit 1
fi
# GITHUB_REPOSITORY has a format of 'company/service'
service="${GITHUB_REPOSITORY#*/}"
echo "service=$service" >> "$GITHUB_OUTPUT"

if [ -d s3 ]; then
  echo "aws_s3=true" >> "$GITHUB_OUTPUT"
fi

if [ -d s3 ] || [ "$AWS_ECR" = "true" ] || [ -n "$AWS_CODEARTIFACT_MAVEN" ] || [ "$AWS_CODEARTIFACT_NPM" = "true" ]; then
  if [ -z "$AWS_ACCOUNT" ] || [ -z "$AWS_REGION" ] || [ -z "$AWS_ROLE" ]; then
    echo "Error: aws-account, aws-region, and aws-role must all be provided" >&2
    exit 1
  fi
fi

if [ -n "$AWS_CODEARTIFACT_MAVEN" ] && [ -z "$AWS_CODEARTIFACT_DOMAIN" ]; then
  echo "Error: aws-codeartifact-domain must be provided when aws-codeartifact-maven is set" >&2
  exit 1
fi

if [ "$AWS_CODEARTIFACT_NPM" = "true" ] && [ -z "$AWS_CODEARTIFACT_DOMAIN" ]; then
  echo "Error: aws-codeartifact-domain must be provided when aws-codeartifact-npm is true" >&2
  exit 1
fi

# one input aws-codeartifact-repository serves both types: a repo publishes one library, either maven or npm
if [ -n "$AWS_CODEARTIFACT_MAVEN" ] && [ "$AWS_CODEARTIFACT_NPM" = "true" ]; then
  echo "Error: aws-codeartifact-maven and aws-codeartifact-npm cannot be used together" >&2
  exit 1
fi

if [ -n "$AWS_CODEARTIFACT_MAVEN" ]; then
  echo "codeartifact_repository=${AWS_CODEARTIFACT_REPOSITORY:-maven}" >> "$GITHUB_OUTPUT"
elif [ "$AWS_CODEARTIFACT_NPM" = "true" ]; then
  echo "codeartifact_repository=${AWS_CODEARTIFACT_REPOSITORY:-npm}" >> "$GITHUB_OUTPUT"
fi

if [ -d s3 ] && [ -z "$AWS_S3_BUCKET" ]; then
  echo "Error: aws-s3-bucket must be provided when using S3" >&2
  exit 1
fi

if [ -n "$GCP_ARTIFACT_REPOSITORY" ]; then
  if [ -z "$GCP_PROJECT" ] || [ -z "$GCP_REGION" ] || [ -z "$GCP_SERVICE_ACCOUNT" ] || [ -z "$GCP_WORKLOAD_IDENTITY_PROVIDER" ]; then
    echo "Error: gcp-project, gcp-region, gcp-service-account and gcp-workload-identity-provider must be provided when gcp-artifact-repository is set" >&2
    exit 1
  fi
  echo "gcp_artifact_registry=$GCP_REGION-docker.pkg.dev/$GCP_PROJECT/$GCP_ARTIFACT_REPOSITORY" >> "$GITHUB_OUTPUT"
  echo "gcp_service_account=$GCP_SERVICE_ACCOUNT@$GCP_PROJECT.iam.gserviceaccount.com" >> "$GITHUB_OUTPUT"
fi
