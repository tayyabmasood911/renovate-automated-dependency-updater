SHELL := /usr/bin/env bash

.PHONY: help validate lint test clean

help:
	@echo "Available commands:"
	@echo "  make validate  - Validate renovate.json, presets, and sample app JSON"
	@echo "  make lint      - Run Python and shell syntax checks"
	@echo "  make test      - Execute automated test suite"
	@echo "  make clean     - Clean temporary Python cache files"

validate:
	bash scripts/validate-config.sh
	python3 -c "import json; [json.load(open(f)) for f in ['renovate.json', 'renovate-schedule.json', 'presets/enterprise-default.json', 'examples/sample-app/package.json']]; print('All JSON files valid.')"

lint:
	python3 -m py_compile tests/test_validation.py
	bash -n scripts/validate-config.sh scripts/healthcheck.sh

test:
	python3 -m pytest -v

clean:
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -exec rm -rf {} +
