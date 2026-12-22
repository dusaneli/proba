#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
ENVIRONMENT="${1:-dev}"
ENVIRONMENT_DIR="${ROOT}/environments/${ENVIRONMENT}"
MODULES_DIR="${ROOT}/modules"

cd "${ENVIRONMENT_DIR}"
terraform init -backend-config=backend.hcl
terraform fmt -recursive -check
terraform validate

for module_dir in "${MODULES_DIR}"/*; do
  [[ -d "${module_dir}" ]] || continue

  terraform -chdir="${module_dir}" fmt -recursive -check
  terraform -chdir="${module_dir}" init -backend=false -input=false
  terraform -chdir="${module_dir}" validate
done

