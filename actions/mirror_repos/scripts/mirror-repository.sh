#!/bin/bash

# set -x
set -euo pipefail

function usage() {
    echo "DESCRIPTION
    Clone the source repository and mirror it to the destination organization.

SYNOPSIS
    $0 <sourceOrganizationName> <repositoryName> <destinationOrganizationName>

EXAMPLE
    $0 hitachisolutionsamerica empower-github empowerplatform
"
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
if [ $# -ne 3 ]; then
    log "ERROR" "Missing arguments"
    usage
    exit ${ERROR_MISSING_ARGUMENTS}
fi

sourceOrganizationName=${1}
repositoryName=${2}
destinationOrganizationName=${3}

SOURCE_CREDENTIALS=""
if [ -n "${SOURCE_ORGANIZATION_TOKEN:-}" ]; then
    SOURCE_CREDENTIALS="x-access-token:${SOURCE_ORGANIZATION_TOKEN}@"
fi

DESTINATION_CREDENTIALS=""
if [ -n "${DESTINATION_ORGANIZATION_TOKEN:-}" ]; then
    DESTINATION_CREDENTIALS="x-access-token:${DESTINATION_ORGANIZATION_TOKEN}@"
fi

# Compose remote URLs
DESTINATION_REMOTE="https://${SOURCE_CREDENTIALS}github.com/${destinationOrganizationName}/${repositoryName}.git"
SOURCE_REMOTE="https://${DESTINATION_CREDENTIALS}github.com/${sourceOrganizationName}/${repositoryName}.git"

# Clone source repository
git clone --bare "${SOURCE_REMOTE}"

# Mirror changes to destination repository
cd "${repositoryName}.git"
git remote add destination "${DESTINATION_REMOTE}"
git config user.name "github-actions[bot]"
git config user.email "github-actions[bot]@users.noreply.github.com"
git push --mirror destination

# Clean up
cd ..
rm -rf "${repositoryName}.git"
