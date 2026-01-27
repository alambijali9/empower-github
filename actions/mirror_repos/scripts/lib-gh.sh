#!/bin/bash

# Print log message to stdout
function log() {
    local log_level=${1}
    local message=${2}
    echo "${log_level} - ${message}" >&2
}

# List repositories in organization
function list_repositories() {
    local organizationName=${1}
    gh repo list "${organizationName}" --json name
}

# Does repository exist
function repository_exists() {
    local organizationName=${1}
    local repositoryName=${2}
    local output=""
    output=$(gh repo view "${organizationName}/${repositoryName}" --json name || echo "dest-repo-not-found")
    if [[ "$output" == "dest-repo-not-found" ]]; then
        false
    else
        true
    fi
}
