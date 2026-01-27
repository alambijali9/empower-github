#!/bin/bash

# set -x
set -euo pipefail

function usage() {
    echo "DESCRIPTION
    Synchronizes a repository from the source to the destionation organization. Creates the destination repository if it does not exist. 

SYNOPSIS
    $0 <sourceOrganizationName> <repositoryName> <destinationOrganizationName>

EXAMPLE
    $0 hitachisolutionsamerica empower-github empowerplatform
"
}

# Get repository settings
function get_repository_settings() {
    local organizationName=${1}
    local repositoryName=${2}
    local sourceSettings=""
    sourceSettings=$(gh repo view "${organizationName}/${repositoryName}" --json name,description,homepageUrl,isPrivate,hasIssuesEnabled,hasProjectsEnabled,hasWikiEnabled)
    echo "${sourceSettings}"
}

# Create repository
function create_repository() {
    local destinationOrganizationName=${1}
    local repositoryName=${2}
    local sourceSettings=${3}
    local args=()
    if [[ -n "$(echo "${sourceSettings}" | jq -r '.description')" ]]; then
        args+=(--description=\'"$(echo "${sourceSettings}" | jq -r '.description')"\')
    fi
    if [[ -n "$(echo "${sourceSettings}" | jq -r '.homepageUrl')" ]]; then
        args+=(--homepage=\'"$(echo "${sourceSettings}" | jq -r '.homepageUrl')"\')
    fi
    if [[ "$(echo "${sourceSettings}" | jq -r '.isPrivate')" == "true" ]]; then
        args+=(--private)
    else
        args+=(--public)
    fi
    if [[ "$(echo "${sourceSettings}" | jq -r '.hasWikiEnabled')" == "false" ]]; then
        args+=(--disable-wiki)
    fi
    if [[ "$(echo "${sourceSettings}" | jq -r '.hasIssuesEnabled')" == "false" ]]; then
        args+=(--disable-issues)
    fi
    if [[ "$(echo "${sourceSettings}" | jq -r '.hasProjectsEnabled')" == "false" ]]; then
        args+=(--disable-projects)
    fi

    gh repo create \
        "${destinationOrganizationName}/${repositoryName}" \
        "${args[@]}"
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
if ! repository_exists "${destinationOrganizationName}" "${repositoryName}"; then
    # Get source repository settings
    sourceSettings=$(get_repository_settings "${sourceOrganizationName}" "${repositoryName}")
    
    # Create destination repository
    create_repository "${destinationOrganizationName}" "${repositoryName}" "${sourceSettings}"
    log "INFO" "Repository ${destinationOrganizationName}/${repositoryName} created"
else
    log "INFO" "Repository ${destinationOrganizationName}/${repositoryName} already exists"
fi

# Mirror repository
log "INFO" "Mirroring ${sourceOrganizationName}/${repositoryName} to ${destinationOrganizationName}/${repositoryName}"
"${wd}/mirror-repository.sh" "${sourceOrganizationName}" "${repositoryName}" "${destinationOrganizationName}"
