#!/bin/bash

# init.sh - Interactive Python project initialization script
# This script configures pyproject.toml and sets up the development environment

set -e  # Exit on error

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print functions
print_header() {
    echo ""
    echo "========================================"
    echo "$1"
    echo "========================================"
    echo ""
}

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if pyproject.toml exists
if [ ! -f "pyproject.toml" ]; then
    print_error "pyproject.toml not found in current directory!"
    exit 1
fi

print_header "Python Project Initialization"

print_info "This script will configure your Python project and set up the development environment."
echo ""

# Read current values from pyproject.toml
current_name=$(grep '^name = ' pyproject.toml | sed 's/name = "\(.*\)"/\1/')
current_version=$(grep '^version = ' pyproject.toml | sed 's/version = "\(.*\)"/\1/')
current_description=$(grep '^description = ' pyproject.toml | sed 's/description = "\(.*\)"/\1/')
current_python=$(grep '^requires-python = ' pyproject.toml | sed 's/requires-python = "\(.*\)"/\1/')

# Get user input for project configuration
print_header "Project Configuration"

echo -e "Current name: ${YELLOW}${current_name}${NC}"
read -p "Enter project name [press Enter to keep current]: " new_name
new_name=${new_name:-$current_name}

echo ""
echo -e "Current description: ${YELLOW}${current_description}${NC}"
read -p "Enter project description [press Enter to keep current]: " new_description
new_description=${new_description:-$current_description}

echo ""
echo -e "Current version: ${YELLOW}${current_version}${NC}"
read -p "Enter project version [press Enter to keep current]: " new_version
new_version=${new_version:-$current_version}

echo ""
echo -e "Current Python requirement: ${YELLOW}${current_python}${NC}"
read -p "Enter minimum Python version (e.g., >=3.11) [press Enter to keep current]: " new_python
new_python=${new_python:-$current_python}

# Update pyproject.toml with new values
print_info "Updating pyproject.toml with new configuration..."

sed -i "s/^name = .*/name = \"${new_name}\"/" pyproject.toml
sed -i "s/^version = .*/version = \"${new_version}\"/" pyproject.toml
sed -i "s/^description = .*/description = \"${new_description}\"/" pyproject.toml
sed -i "s/^requires-python = .*/requires-python = \"${new_python}\"/" pyproject.toml

print_success "Configuration updated successfully!"
echo ""

# Display summary
print_header "Configuration Summary"
echo "  Project Name:        ${new_name}"
echo "  Version:             ${new_version}"
echo "  Description:         ${new_description}"
echo "  Python Requirement:  ${new_python}"
echo ""

# Ask if user wants to continue with installation
print_header "Development Environment Setup"

echo "The following steps will be performed:"
echo "  1. Create virtual environment (python -m venv venv)"
echo "  2. Activate virtual environment"
echo "  3. Install the project in editable mode"
echo "  4. Install development dependencies (black, isort, flake8)"
echo ""

read -p "Do you want to continue with the installation? (y/n): " continue_install

if [[ ! "$continue_install" =~ ^[Yy]$ ]]; then
    print_warning "Installation aborted by user."
    print_info "Your pyproject.toml has been updated. You can install dependencies manually later."
    exit 0
fi

# Create virtual environment
print_info "Creating virtual environment..."
python -m venv venv
print_success "Virtual environment created at ./venv"

# Activate virtual environment and install dependencies
print_info "Installing dependencies..."
echo ""

# Use explicit path to venv python to avoid activation issues
VENV_PYTHON="./venv/bin/python"
VENV_PIP="./venv/bin/pip"

# Check if pip upgrade is available and ask user
CURRENT_PIP_VERSION=$($VENV_PIP --version | awk '{print $2}')
print_info "Current pip version: ${CURRENT_PIP_VERSION}"
print_info "Checking for pip updates..."
echo ""

# Check if newer version is available and get the version number (show full output)
OUTDATED_OUTPUT=$($VENV_PYTHON -m pip list --outdated 2>&1)
echo "$OUTDATED_OUTPUT"
echo ""

OUTDATED_INFO=$(echo "$OUTDATED_OUTPUT" | grep "^pip ")

if [ -n "$OUTDATED_INFO" ]; then
    # Extract the available version from the output
    AVAILABLE_VERSION=$(echo "$OUTDATED_INFO" | awk '{print $3}')
    print_warning "A newer version of pip is available: ${AVAILABLE_VERSION}"
    read -p "Do you want to upgrade pip from ${CURRENT_PIP_VERSION} to ${AVAILABLE_VERSION}? (y/n): " upgrade_pip
    echo ""

    if [[ "$upgrade_pip" =~ ^[Yy]$ ]]; then
        print_info "Upgrading pip from ${CURRENT_PIP_VERSION} to ${AVAILABLE_VERSION}..."
        echo ""
        $VENV_PYTHON -m pip install --upgrade pip
        echo ""
        NEW_PIP_VERSION=$($VENV_PIP --version | awk '{print $2}')
        print_success "pip upgraded: ${CURRENT_PIP_VERSION} -> ${NEW_PIP_VERSION}"
        echo ""
    else
        print_info "Skipping pip upgrade. Continuing with pip ${CURRENT_PIP_VERSION}"
        echo ""
    fi
else
    print_success "pip is already up to date (${CURRENT_PIP_VERSION})"
    echo ""
fi

echo ""

# Install project in editable mode with dev dependencies
print_info "Installing project with development dependencies..."
echo ""
$VENV_PIP install -e ".[dev]"
echo ""
print_success "All dependencies installed successfully"

# Final success message
echo ""
print_header "Installation Successful!"

echo ""
echo "Your Python development environment is now ready!"
echo ""
echo "PROJECT DETAILS:"
echo "  Name:     ${new_name}"
echo "  Version:  ${new_version}"
echo ""
echo "NEXT STEPS:"
echo ""
echo "  1. Activate the virtual environment:"
echo "     source venv/bin/activate"
echo ""
echo "  2. Verify installation:"
echo "     python --version"
echo "     pip list"
echo ""
echo "  3. Start coding!"
echo "     - Format code:  make format  (or: black . && isort .)"
echo "     - Lint code:    make lint    (or: flake8 .)"
echo "     - Run checks:   make check   (format + lint)"
echo ""
echo "IMPORTANT REMINDERS:"
echo ""
echo "  - You can safely delete this init.sh script now:"
echo "    rm init.sh"
echo ""
echo "  - If you cloned this from GitHub, remember to reinitialize git:"
echo "    rm -rf .git"
echo "    git init"
echo "    git add ."
echo "    git commit -m \"Initial commit\""
echo ""
echo "  - Don't forget to add a remote if you want to push to GitHub:"
echo "    git remote add origin <your-repository-url>"
echo "    git branch -M main"
echo "    git push -u origin main"
echo ""
echo "Happy coding!"
echo ""
