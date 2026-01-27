"""Rudimentary FDS webhook endpoint client."""

import argparse
import json
import logging
import re
import requests
import uuid


logging.basicConfig(format="%(message)s")
log = logging.getLogger(__name__)

fds_hostname_pattern = re.compile(r"(?:dv.|in.)?frontdoor\.empoweranalytics\.io")


def post_payload(url: str, payload: dict) -> int:
    """Post a payload to a URL and return the status code of the response."""
    response = requests.post(url, json=payload)
    # Always return the response status code, even if it's not 200
    try:
        response.raise_for_status()
    except requests.exceptions.HTTPError as e:
        log.exception(e)
    return response.status_code


def call_fds_webhook_endpoint(url: str, status: str, details: dict) -> int:
    """Call the webhook endpoint with the given status and details. Return the status code of the response."""
    return post_payload(url, {"status": status, "details": json.dumps(details)})


def validate_webhook_url(url: str) -> None:
    """Validate that the webhook URL is a valid, known URL."""
    assert fds_hostname_pattern.search(url) is not None

    assert url.startswith("https://")
    assert url.endswith("/")


def validate_status(status: str) -> None:
    """Validate that the status is one of the allowed values."""
    assert status in [
        "GITHUB_EVENT_RECEIVED",
        "GITHUB_EVENT_FAILED",
        "GITHUB_EVENT_PULL_REQUEST_SUCCESS",
        "GITHUB_EVENT_PULL_REQUEST_FAILED",
        "GITHUB_EVENT_INPUT_VALIDATION_SUCCESS",
        "GITHUB_EVENT_INPUT_VALIDATION_FAILED",
        "GITHUB_EVENT_CONFIGURATION_GENERATION_SUCCESS",
        "GITHUB_EVENT_CONFIGURATION_GENERATION_FAILED",
    ]


def validate_guid(guid: str) -> None:
    """Validate that the GUID is a valid UUID."""
    uuid.UUID(str(guid))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--message", type=str, help="Human-readable message", required=True)
    parser.add_argument("--status", type=str, help="FDS status code", required=True)
    parser.add_argument("--tenant", type=str, help="Tenant ID", required=True)
    parser.add_argument("--webhook", type=str, help="Webhook URL", required=True)
    parser.add_argument("--error-message", type=str, help="Error message", required=False)

    args = parser.parse_args()

    validate_status(args.status)
    validate_guid(args.tenant)

    details = {"message": args.message, "tenant_id": args.tenant}

    if args.error_message:
        details["error"] = args.error_message

    status_code = call_fds_webhook_endpoint(
        url=args.webhook,
        status=args.status,
        details=details,
    )
    print(f"{status_code}")
