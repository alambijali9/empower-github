# Call FDS Webhook Endpoint

This action sends a message to Front Door Service's webhook endpoint.

## Inputs

### `message`

**Required**: Human-readable message.

### `status`

**Required**: Front Door Service status identifier [GITHUB_EVENT_RECEIVED, GITHUB_EVENT_FAILED, GITHUB_EVENT_PULL_REQUEST_SUCCESS]

### `tenantId`

**Required**: Tenant ID (GUID).

### `webhookUrl`

**Required**: Front Door Service Webhook URL

### `errorMessage`

Error message, if any.

## Outputs

### `statusCode`

HTTP Status code of the webhook call.

## Example usage

```yaml
- name: Call FDS Webhook Endpoint
  uses: empowerplatform/empower-github/actions/call_fds_webhook_endpoint@main
  inputs:
    message: "Enterprise 'meso' has been dispatched and saved to JSON file."
    status: "GITHUB_EVENT_RECEIVED"
    tenantId: "e85feadf-11e7-47bb-a160-43b98dcc96f1"
    webhookUrl: "https://dv.frontdoor.empoweranalytics.io/api/v1/saas/deployments/00000000-0000-0000-0000-000000000000/log/"
```

With error message:
```yaml
- name: Call FDS Webhook Endpoint
  uses: empowerplatform/empower-github/actions/call_fds_webhook_endpoint@main
  inputs:
    message: "Enterprise 'meso' failed to dispatch and save to JSON file."
    status: "GITHUB_EVENT_FAILED"
    tenantId: "e85feadf-11e7-47bb-a160-43b98dcc96f1"
    webhookUrl: "https://dv.frontdoor.empoweranalytics.io/api/v1/saas/deployments/00000000-0000-0000-0000-000000000000/log/"
    errorMessage: "processPayload failed to validate the payload"
```


## Local testing

### Prerequisites for Local Testing

Before running local tests, ensure the following prerequisites are met:

* Bash >3.x
* Python >3.7.x
* pip, venv
* GNU Make

#### macOS setup

You can install these tools on macOS using [Homebrew](https://brew.sh)
```sh
brew install python
make install
```

#### Windows setup
You can install these tools on Windows using [Chocolatey](https://chocolatey.org/)

```sh
choco install make
choco install python
choco install pip
choco install virtualenv
```

### Running the unit tests

```bash
make test
```

### Running an integration test

Since we are using a fake deploymentId, FDS will respond with a `404 Not Found` status. 

```bash
make integrationtest
```
