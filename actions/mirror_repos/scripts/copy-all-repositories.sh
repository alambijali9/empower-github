#!/bin/bash

set -x
set -euo pipefail

function usage() {
    echo "Usage: $0 <sourceOrganizationName> <destinationOrganizationName>"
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

sourceOrganizationName=${1}
destinationOrganizationName=${2}

# Create destination repository
for repositoryName in $(list_repositories "${sourceOrganizationName}"); do
    source "${wd}/copy-repository.sh" "${sourceOrganizationName}" "${repositoryName}" "${destinationOrganizationName}"
done