#!/bin/bash

# set -x
set -euo pipefail

function usage() {
    echo "DESCRIPTION
    Migrate a repository from the source to the destionation organization. Archives the source repository.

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

# Create destination repository
"${wd}/copy-repository.sh" "${sourceOrganizationName}" "${repositoryName}" "${destinationOrganizationName}"

# Disable repository workflows at source repository
"${wd}/disable-repository-workflows.sh" "${sourceOrganizationName}" "${repositoryName}"

# Archive source repository in GH
gh repo archive -y "${sourceOrganizationName}/${repositoryName}"
log "INFO" "Repository ${sourceOrganizationName}/${repositoryName} archived"

# echo instructions for engineers to update remote github url
echo "(macOS or Linux) To update the remote URL of the repository, run the following command: "
echo "git remote -v | sed \"s/${sourceOrganizationName}/${destinationOrganizationName}/g\" | awk '{ print \$2 }' | head -n 1 | xargs -I {} git remote set-url origin {}"
