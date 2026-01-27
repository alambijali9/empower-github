# Append container image tag

This action takes an existing container image from a registry and appends a new tag to it.

The original tag is left intact. 

## Inputs

### `registry`

**Required** The URL of the container registry repository.

Default: `ghcr.io`

### `repository`

**Required** The organization and name of the repository.

Example: `hitachisolutionsamerica/empower-enterprisechat-service`

### `registry_username`

**Required** The username to authenticate with the container registry.

Example: `${{ github.actor }}`

### `registry_token`

**Required** GitHub PAT with **read permissions** to source repository and **write permissions** to destination repository.

Example: `${{ inputs.GITHUB_TOKEN }}`

### `source_tag`

The existing image tag to copy. 

Default: `alpha`.

### `target_tag`

The new tag to append to the image.

Default: `qa`.

## Outputs

### `full_target_tag`

The fully qualified, newly appended tag.

Example: `ghcr.io/hitachisolutionsamerica/empower-enterprisechat-service:qa`

## Example usage

```yaml
- name: Append container image tag
  uses: hitachisolutionsamerica/empower-github/actions/append_image_tag@main
  inputs:
    registry: ghcr.io
    repository: hitachisolutionsamerica/empower-enterprisechat-service
    registry_username: ${{ github.repository_owner }}
    registry_token: ${{ secrets.GITHUB_TOKEN }}
    source_tag: alpha
    target_tag: qa
```

## References

* Docker / CLI Reference / docker image tag https://docs.docker.com/engine/reference/commandline/image_tag/#extended-description