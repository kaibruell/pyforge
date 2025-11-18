# Makefile for Python development workflow automation
# Run 'make <target>' to execute commands, e.g., 'make format' or 'make check'

# .PHONY declares targets that don't create files with the same name
# This prevents conflicts if files named 'format', 'lint', or 'check' exist
.PHONY: format lint check

# Format target: Automatically formats all Python code to a consistent style
# Black reformats code, isort organizes imports
format:
	black .
	isort .

# Lint target: Checks code for style violations and potential errors
# Flake8 analyzes code without modifying it
lint:
	flake8 .

# Check target: Runs formatting, then linting, then confirms success
# This ensures code is formatted AND passes all quality checks
check: format lint
	@echo "✓ All checks passed!"
