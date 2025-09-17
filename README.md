# Python Development Template

Modern Python development template with Poetry, comprehensive linting, formatting, and testing setup.

## Features

- 🐍 Python 3.12+ support
- 📦 Poetry for dependency management
- 🔍 Comprehensive linting with Ruff
- ✨ Code formatting with Black and Ruff
- 🔧 Static type checking with Pyright
- 🧪 Testing with pytest and coverage
- 🏗️ Makefile for common tasks
- 📋 Pre-configured development tools

## Project Structure

```
python-template/
├── app/                    # Main application package
│   ├── __init__.py
│   └── main.py
├── tests/                  # Test files
│   ├── __init__.py
│   └── conftest.py
├── Makefile               # Development commands
├── pyproject.toml         # Poetry and tool configuration
├── pytest.ini            # Pytest configuration
├── poetry.lock           # Poetry lock file
└── README.md             # This file
```

## Prerequisites

- Python 3.12 or higher
- Poetry for dependency management

## Installation

### 1. Install Poetry

If you don't have Poetry installed:

```bash
# Using pip
pip install poetry

# Or using the official installer
curl -sSL https://install.python-poetry.org | python3 -
```

### 2. Clone Project

```bash
git clone <your-repo-url>
cd python-template
```

### 3. Update Project Information

Edit `pyproject.toml` to customize:
```toml
[tool.poetry]
name = "your-project-name"
version = "0.1.0"
description = "Your project description"
authors = ["Your Name <your.email@example.com>"]
```

### 4. Setup Project

```bash
make install
# or 
poetry install
```

## Development

### Available Make Commands

```bash
make help          # Show available commands
make install       # Install dependencies
make format        # Format code and run all linters
make lint          # Run linters only (without formatting)
make test          # Run tests with coverage
make clean         # Clean cache files
```

## Configuration

### Adding Dependencies

```bash
# Add runtime dependency
poetry add package-name

# Add development dependency
poetry add --group dev package-name

# Add from specific version
poetry add "package-name>=1.0.0,<2.0.0"
```

## Development Workflow

1. **Write Code**: Add your code in the `app/` directory

2. **Write Tests**: Add tests in the `tests/` directory

3. **Format & Lint**:
   ```bash
   make format
   ```

4. **Run Tests**:
   ```bash
   make test
   ```

5. **Clean Up**:
   ```bash
   make clean
   ```

## Testing Guidelines

- Place test files in the `tests/` directory
- Name test files with `test_` prefix
- Use pytest markers for organizing tests:
  - `@pytest.mark.unit` for unit tests
  - `@pytest.mark.integration` for integration tests
  - `@pytest.mark.slow` for slow tests

Example test structure:
```python
import pytest
from app.main import your_function

@pytest.mark.unit
def test_your_function():
    assert your_function() == expected_result

@pytest.mark.integration
def test_integration_scenario():
    # Integration test code
    pass
```