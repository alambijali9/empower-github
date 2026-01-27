# Mirror Repositories

This action backs-up (mirrors) a GitHub repositories across to another organization. If the destination repository does not exist, this action will create it, copying some basic settings from the source repository. 

This synchronization process:
1. creates the destination repository, if it does not exist.
1. **overwrites** the destination repository with the contents of the source repository. 
2. **disables** workflows at the destination repository to prevent run duplications.

## Inputs

### `repositoryName`

**Required** The name of the repository to mirror.

### `sourceOrganizationName`

The source GitHub organization name. 

Default: `hitachisolutionsamerica`.

### `sourceOrganizationToken`

**Required** GitHub PAT with **read permissions** to source repository.

### `destinationOrganizationName`

The destination GitHub organization name. 

Default: `empowerplatform`.

### `destinationOrganizationToken`

**Required** GitHub PAT with **write permissions** to destination repository.

## Outputs

N/A

## Example usage

```yaml
- name: Mirror repositories
  uses: hitachisolutionsamerica/empower-github/actions/mirror_repos@main
  inputs:
    repositoryName: empower-github
    sourceOrganizationName: hitachisolutionsamerica
    destinationOrganizationName: empowerplatform
```

## Mirror a repository manually

```bash
$ ./scripts/copy-repository.sh --help
DESCRIPTION
    Synchronizes a repository from the source to the destionation organization. Creates the destination repository if it does not exist. 
 
SYNOPSIS
    ./scripts/copy-repository.sh <sourceOrganizationName> <repositoryName> <destinationOrganizationName>

EXAMPLE
    ./scripts/copy-repository.sh hitachisolutionsamerica empower-github empowerplatform
```

## Migrate repository manually

```bash
$ ./scripts/migrate-repository.sh --help
DESCRIPTION
    Migrate a repository from the source to the destionation organization. Archives the source repository.

SYNOPSIS
    ./scripts/migrate-repository.sh <sourceOrganizationName> <repositoryName> <destinationOrganizationName>

EXAMPLE
    ./scripts/migrate-repository.sh hitachisolutionsamerica empower-github empowerplatform
```