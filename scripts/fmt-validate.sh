#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
terraform -chdir="${ROOT}" fmt -recursive -check

for environment in dev test prod; do
  terraform -chdir="${ROOT}/environments/${environment}" init -backend=false
  terraform -chdir="${ROOT}/environments/${environment}" validate
done

