VENV = .venv
ACTIVATE_VENV = . $(VENV)/bin/activate
PYTHON = $(VENV)/bin/python3
PIP = $(VENV)/bin/pip
PYTEST = $(VENV)/bin/pytest
BLACK = $(VENV)/bin/black

deploymentId = "19ef973d-336d-44b8-8284-6ca29cfc14c5"
frontDoorServiceEnv = "dv"
message = "Enterprise 'mock' has been dispatched and saved to JSON file."
status = "GITHUB_EVENT_PULL_REQUEST_SUCCESS"
tenantId = "e85feadf-11e7-47bb-a160-43b98dcc96f1"
webhookUrl = "https://dv.frontdoor.empoweranalytics.io/api/v1/saas/deployments/${deploymentId}/log/"

# positive test
extra_args = 
# negative test
# errorMessage = "Failed to parse JSON file."
# extra_args = "--error-message='${errorMessage}'"

$(VENV):
	python3 -m venv $(VENV)

$(PYTHON): $(VENV)

$(PYTEST):
	$(PIP) install pytest

$(BLACK):
	$(PIP) install black

.PHONY: clean
clean:
	rm -rf $(VENV)

.PHONY: install
install: $(VENV)
	$(PYTHON) -m pip install --upgrade pip
	$(PIP) install -r requirements.txt

.PHONY: format
format: $(BLACK)
	$(PYTHON) -m black --line-length 120 .

.PHONY: test
test: $(PYTHON) $(PYTEST)
	$(PYTHON) -m pytest test_main.py

.PHONY: integrationtest
integrationtest: $(VENV)
	$(PYTHON) main.py \
		--message ${message} \
		--status ${status} \
		--tenant ${tenantId} \
		--webhook ${webhookUrl}
		${extra_args}
