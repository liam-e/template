.PHONY: all install test lint clean dev-install

all: install test lint

install:
	pip install -e .

dev-install:
	pip install -e .[dev]

test:
	pytest tests/

lint:
	flake8 src/ tests/

clean:
	rm -rf .venv/
	find . -type d -name "__pycache__" -exec rm -rf {} +
