#!/bin/bash

set -x
set -euo pipefail

function usage() {
    echo "DESCRIPTION
    Disables all workflows in a repository

SYNOPSIS
    $0 <organizationName> <repositoryName>

EXAMPLE
    $0 hitachisolutionsamerica empower-github
"
}

# List repository workflows
function list_repository_workflows() {
    local organizationName=${1}
    local repositoryName=${2}
    gh workflow list \
        --repo "${organizationName}/${repositoryName}" \
        --json id \
        | jq -r '.[].id'
}

# Disable repository workflow
function disable_repository_workflow() {
    local organizationName=${1}
    local repositoryName=${2}
    local workflowId=${3}
    gh workflow disable \
        --repo "${organizationName}/${repositoryName}" \
        "${workflowId}"
    log "INFO" "Disabled workflow ${workflowId} in repository ${organizationName}/${repositoryName}"
}

readonly ERROR_MISSING_ARGUMENTS=1

wd="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
source "${wd}/lib-gh.sh"

# Handle help argument
if [ $# -eq 0 ] || [ "${1}" == "--help" ] || [ "${1}" == "-h" ]; then
    usage
    exit 0
fi

# Ensure required arguments are passed
if [ $# -ne 2 ]; then
    log "ERROR" "Missing arguments"
    usage
    exit ${ERROR_MISSING_ARGUMENTS}
fi

organizationName="${1}"
repositoryName="${2}"

# Disable all repository workflows
for workflowId in $(list_repository_workflows "${organizationName}" "${repositoryName}"); do
    disable_repository_workflow "${organizationName}" "${repositoryName}" "${workflowId}"
done
