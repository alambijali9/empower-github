import pytest

from main import (
    post_payload,
    validate_status,
    validate_guid,
    validate_webhook_url,
)


@pytest.mark.parametrize(
    "url",
    [
        "https://frontdoor.empoweranalytics.io/api/v1/saas/deployments/123/log/",
        "https://dv.frontdoor.empoweranalytics.io/api/v1/saas/deployments/456/log/",
        "https://in.frontdoor.empoweranalytics.io/api/v1/saas/deployments/789/log/",
    ],
)
def test_validate_webhook_url(url: str):
    """Test that validate_webhook_url does not raise an exception when called with a valid, known URL."""
    validate_webhook_url(url)


def test_validate_webhook_url_raises_exception_without_https():
    with pytest.raises(AssertionError):
        validate_webhook_url("http://frontdoor.empoweranalytics.io/api/v1/saas/deployments/123/log/")


def test_validate_webhook_url_raises_exception_when_not_fds():
    """Test that validate_webhook_url raises an exception when called with an unknown URL."""
    with pytest.raises(AssertionError):
        validate_webhook_url("https://fake.google.com/api/v1/saas/deployments/123/log/")


def test_validate_webhook_url_raises_exception_without_final_slash():
    with pytest.raises(AssertionError):
        validate_webhook_url("https://frontdoor.empoweranalytics.io/api/v1/saas/deployments/123/log")


def test_validate_status():
    """Test that validate_status raises an AssertionError when called with an invalid status."""
    with pytest.raises(AssertionError):
        validate_status("foo")
    validate_status("GITHUB_EVENT_RECEIVED")
    validate_status("GITHUB_EVENT_FAILED")
    validate_status("GITHUB_EVENT_PULL_REQUEST_SUCCESS")
    validate_status("GITHUB_EVENT_PULL_REQUEST_FAILED")
    validate_status("GITHUB_EVENT_INPUT_VALIDATION_SUCCESS")
    validate_status("GITHUB_EVENT_INPUT_VALIDATION_FAILED")
    validate_status("GITHUB_EVENT_CONFIGURATION_GENERATION_SUCCESS")
    validate_status("GITHUB_EVENT_CONFIGURATION_GENERATION_FAILED")


def test_validate_guid():
    """Test that validate_guid raises a ValueError when called with an invalid GUID."""
    with pytest.raises(ValueError):
        validate_guid("foo")
    validate_guid("19ef973d-336d-44b8-8284-6ca29cfc14c5")


def test_post_payload_does_not_raise_exception():
    """Test that post_payload does not raise an exception when called with a valid URL."""
    post_payload("https://httpbin.org/status/404", {"status": "foo", "details": "bar"})
