.PHONY: help venv install freeze lint format test run-api

help:
	@echo "Targets:"
	@echo "  make venv      - create virtual env"
	@echo "  make install   - install requirements"
	@echo "  make freeze    - write current pinned deps to requirements.txt"
	@echo "  make lint      - run ruff"
	@echo "  make format    - run black"
	@echo "  make test      - run pytest"
	@echo "  make run-api   - run FastAPI server"

venv:
	python3 -m venv .venv
	@echo "Activate with: source .venv/bin/activate"

install:
	pip install --upgrade pip
	pip install -r requirements.txt

freeze:
	pip freeze > requirements.txt

lint:
	ruff check .

format:
	black .

test:
	pytest -q

run-api:
	uvicorn service.app:app --reload --host 0.0.0.0 --port 8000

