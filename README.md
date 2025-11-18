# Python Project Template

Minimal Python project setup with automated development environment configuration.

## Quick Start

```bash
./init.sh
```

The script will:
- Configure project metadata (name, version, description)
- Create virtual environment
- Install development dependencies (black, isort, flake8)

## Development

```bash
# Activate virtual environment
source venv/bin/activate

# Format code
make format

# Lint code
make lint

# Run all checks
make check
```

## Configuration

- `pyproject.toml` - Project metadata and dependencies
- `.flake8` - Linting rules (Black-compatible)
- `Makefile` - Development workflow automation

## Requirements

- Python >= 3.11

## Understanding the Setup

This project was created to simplify Python development workflows within virtual environments. After moving away from VSCode, I needed a robust, standalone linting and formatting solution that provides full control over the development environment without relying on IDE-specific configurations.

The setup integrates seamlessly with CI/CD pipelines, allowing consistent code quality checks across local development and automated deployment workflows. By using standard tools (Black, isort, Flake8) configured through `pyproject.toml` and `.flake8`, this template ensures reproducible, maintainable Python projects with minimal overhead.

For a deeper understanding of the configuration and tooling choices, please review the following files:

- [`dev.md`](dev.md) - Comprehensive documentation on Black, isort, and Flake8 configuration options
- [`pyproject.toml`](pyproject.toml) - Project metadata, dependencies, and tool configurations
- [`.flake8`](.flake8) - Detailed Flake8 linting rules and Black compatibility settings

These files contain extensive comments explaining what each configuration option does and why it was chosen, giving you complete transparency and control over your development environment.
