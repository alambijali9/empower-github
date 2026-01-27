# empower-github
This repository hosts reusable components that the Empower team uses to avoid duplication when designing CI processes.

## Resuable Workflow RULES
1. Workflow MUST be configured to NOT RUN on events it cannot or shouldn't be run on. E.g. the workflow MUST be guarded.

## Notes
1. A lot of information online about actions and workflows is out of date. Especially composite actions and reusable workflows. Please check the official documentation before making decisions about this.
2. Reusable workflow can be nested ONLY 4 times, but provides better logging than complex composite actions.
3. In general, we want to attempt to minimize the total amount of maintenance and therefore should make heavy use of reusable workflow over wrapping actions.
4. Avoid wrapping actions for the sake of controlling the version centrally. Consider if workflow is a better option to better abstract what you are trying to do.
5. Keep in mind that jobs are an execution context, so if you nest a workflow you need to upload/download assets, which takes time.

## Workflows Overview
1. [Update QA Version Workflow](.github/workflows/update-qa-version.yml)

    This repository contains a GitHub Actions workflow to update the version of selected clients in the `empower-tenant` repository.

    The `update-qa-version.yml` workflow is designed to update the version keys in the specified `deploy.yaml` file for `meso` and `capax` clients. The workflow can be triggered by other workflows using the `workflow_call` event.

    ### Inputs

    - `filePath`: Path to the `deploy.yaml` file.
    - `repository`: Application repository name.
    - `version`: Version to update in the `deploy.yaml`.
    - `client`: Client name (e.g., meso, capax).

    ### Secrets

    - `githubToken`: GitHub Token for authentication.

    ### Contribution Guide

    To add new repositories to the `REPO_VERSION_KEYS` mapping in the [update-qa-version.yml](.github/workflows/update-qa-version.yml)

    #### Steps to Add a Repository

    1. **Identify Repository and Keys**
        - Note the repository name.
        - Identify version keys to update (e.g., `key1 key2`).

    2. **Update Mapping**
        - In the `update-qa-version.yml` workflow file, locate the `REPO_VERSION_KEYS` dictionary.
        - Add the repository:
          ```bash
          REPO_VERSION_KEYS["<repository-name>"]="<key1> <key2>"
          ```
    3. **Test the Changes**
        - Test the changes by triggering the workflow with the new repository and verifying that the version keys are updated correctly in the specified `deploy.yaml` file.

    ### Example
    If you want to add a new repository named `empower-new-service` with version keys `newKey1` and `newKey2`, you would update the `REPO_VERSION_KEYS` dictionary as follows:

    ```yaml
    declare -A REPO_VERSION_KEYS
    REPO_VERSION_KEYS["empower-dataapi-service"]="dataApiVersion"
    REPO_VERSION_KEYS["empower-coreapi-service"]="coreApiVersion"
    REPO_VERSION_KEYS["empower-spark"]="empSparkVersion"
    REPO_VERSION_KEYS["empower"]="databricksNotebooksVersion azDatafactoryVersion"
    REPO_VERSION_KEYS["empower-new-service"]="newKey1 newKey2"
    ```