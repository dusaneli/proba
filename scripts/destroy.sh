#!/usr/bin/env bash
set -euo pipefail

ENVIRONMENT="${1:-dev}"
cd "$(dirname "$0")/../environments/${ENVIRONMENT}"
terraform destroy -var-file="${ENVIRONMENT}.tfvars"
