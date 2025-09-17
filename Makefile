.PHONY: help format lint test clean install

# Default target
help:
	@echo "Available commands:"
	@echo "  make format        - Format code and run all linters"
	@echo "  make lint          - Run all linters without formatting"
	@echo "  make test          - Run tests"
	@echo "  make install       - Install dependencies"
	@echo "  make clean         - Clean cache files"

# Format code and run linters
format:
	@echo "Running Black formatter..."
	@poetry run black app/ tests/
	@echo "Running Ruff with auto-fix..."
	@poetry run ruff check --fix app/ tests/
	@echo "Running Ruff formatter..."
	@poetry run ruff format app/ tests/
	@echo "Running Pyright..."
	@poetry run pyright
	@echo "All formatting and linting checks passed!"

# Run linters only (without formatting, stops on first error)
lint:
	@echo "Running Ruff linter..."
	@poetry run ruff check app/ tests/
	@echo "Running Pyright..."
	@poetry run pyright
	@echo "All linting checks passed!"

# Testing
test:
	@echo "Running tests..."
	poetry run pytest --cov=app --cov-report=html --cov-report=term tests/ -v

# Development setup
install:
	@echo "Installing dependencies..."
	poetry install

# Clean up
clean:
	@echo "Cleaning up cache files..."
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete 2>/dev/null || true
	find . -type f -name "*.pyo" -delete 2>/dev/null || true
	find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name ".mypy_cache" -exec rm -rf {} + 2>/dev/null || true
