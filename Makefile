.PHONY: all install test lint clean dev-install format type-check

all: install test lint

install:
	pip install -e .

dev-install:
	pip install -e .[dev]

test:
	pytest tests/ -v

lint:
	flake8 src/ tests/
	# Optional: Add mypy if you want static type checking
	# mypy src/

format:
	black src/ tests/
	isort src/ tests/

type-check:
	mypy src/

clean:
	rm -rf .venv/
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type d -name "*.egg-info" -exec rm -rf {} +