# Official Example configuration for Black.
https://github.com/psf/black/blob/main/pyproject.toml


# Official Documentation for isort
https://pycqa.github.io/isort/docs/configuration/config_files.html
https://pycqa.github.io/isort/docs/configuration/options.html
https://pycqa.github.io/isort/docs/configuration/black_compatibility.html

## Most Important Configuration Options for isort

### Base Configuration (Black-compatible)
profile = "black"              # Preconfigured preset for Black compatibility
line_length = 88               # Maximum line length (default: 88, like Black)
skip_gitignore = true          # Respects .gitignore files

### Import Organization
src_paths = ["src", "tests"]   # Explicit source paths for first-party detection
known_first_party = ["myapp"]  # Manual definition of own modules
known_third_party = ["django"] # Manual definition of third-party modules
sections = ["FUTURE", "STDLIB", "THIRDPARTY", "FIRSTPARTY", "LOCALFOLDER"]

### Formatting
multi_line_output = 3          # Mode for multi-line imports (0-10)
include_trailing_comma = true  # Trailing comma for multi-line imports
use_parentheses = true         # Uses parentheses for line continuation
force_grid_wrap = 0            # Forces grid wrapping from N imports onwards

### Sorting
force_alphabetical_sort = true              # Force alphabetical sorting
force_sort_within_sections = true           # Sorting within sections
order_by_type = true                        # Sorts by type (CONSTANT, Class, variable)
length_sort = true                          # Sorts by string length
reverse_relative = true                     # Reverses relative imports

### Spacing
lines_after_imports = 2        # Blank lines after imports
lines_between_sections = 1     # Blank lines between import sections
lines_between_types = 0        # Blank lines between direct and from imports

### Skipping & Filtering
skip = ["__init__.py"]         # Files to skip
skip_glob = ["*/migrations/*"] # Glob patterns to skip
extend_skip = ["build"]        # Additional files to skip

### Other Useful Options
atomic = true                  # Prevents output on syntax errors
filter_files = true            # Filters explicitly passed files
honor_noqa = true              # Respects # noqa comments
remove_redundant_aliases = true # Removes redundant aliases (e.g. import os as os)
float_to_top = false           # Moves unindented imports to top



# Official Documentation for Flake8
https://flake8.pycqa.org/en/latest/user/configuration.html
https://flake8.pycqa.org/en/latest/user/options.html
https://black.readthedocs.io/en/stable/guides/using_black_with_other_tools.html

## Error Codes - Where they come from
Flake8 combines multiple tools and uses their error codes:

E & W codes - pycodestyle (PEP 8 style checker)
https://flake8.pycqa.org/en/latest/user/error-codes.html
https://pycodestyle.pycqa.org/en/latest/intro.html

F codes - PyFlakes (logical errors: undefined names, unused imports, etc.)
https://github.com/PyCQA/pyflakes

C codes - McCabe (complexity checker)
C901 only - complexity threshold violations

B codes - flake8-bugbear (plugin, optional)
https://github.com/PyCQA/flake8-bugbear

D codes - flake8-docstrings (plugin, optional)
https://github.com/PyCQA/flake8-docstrings

## Most Important Configuration Options for Flake8

### IMPORTANT: Flake8 and pyproject.toml
Flake8 does NOT natively support pyproject.toml!
Solution 1: Install plugin: pip install Flake8-pyproject (then use [tool.flake8] in pyproject.toml)
Solution 2: Use .flake8, setup.cfg or tox.ini file

Configuration file: .flake8, setup.cfg or tox.ini
Section header: [flake8]

### Black Compatibility (ESSENTIAL!)
max-line-length = 88              # Match Black's line length
extend-ignore = E203, W503        # E203: whitespace before ':', W503: line break before binary operator

### File Handling & Exclusions
exclude = .git,__pycache__,.venv,venv,.eggs,*.egg,.tox,.nox,build,dist
extend-exclude = migrations       # Add to default exclude list
filename = *.py                   # File patterns to check

### Error Code Selection
select = E,F,W,C90                # Explicit selection (default: all installed plugins)
extend-select = B,B950            # Add additional codes (e.g. with flake8-bugbear)
ignore =                          # Codes to suppress (default: E121,E123,E126,E226,E24,E704,W503,W504)
per-file-ignores =                # File-specific error suppression
    __init__.py:F401              # Unused imports in __init__ are OK
    tests/*:S101                  # Allow assert in tests

### Code Style Rules
max-doc-length = 88               # Match line-length for docstrings
indent-size = 4                   # Spaces per indentation level (default: 4)
hang-closing = False              # Don't prefer hanging closing brackets

### Output & Reporting
count = True                      # Show total error count
statistics = True                 # Show error frequency statistics
show-source = True                # Print source code for each error
format = default                  # Output formatter (default, pylint, quiet-filename, etc.)
output-file = report.txt          # Redirect output to file
tee = True                        # Print to stdout AND file

### Performance
jobs = auto                       # Parallel processing (auto = CPU count)
benchmark = False                 # Collect performance metrics

### Plugin & Extension Options
require-plugins = flake8-bugbear  # Mandatory plugins
enable-extensions = G             # Enable off-by-default extensions
doctests = True                   # Check docstring examples
max-complexity = 10               # McCabe complexity threshold

### Advanced Options
disable-noqa = False              # Respect # noqa comments (default: false)
builtins = _                      # Additional builtin names

### Verbosity
quiet = 0                         # 0=normal, 1=quiet, 2=very quiet
verbose = 0                       # 0=normal, 1=verbose, 2=very verbose

### All Available Error Codes
E - PEP 8 style errors
F - PyFlakes errors (undefined names, unused imports, etc.)
W - PEP 8 style warnings
C90 - McCabe complexity
B - flake8-bugbear (plugin required)
D - flake8-docstrings (plugin required)
I - flake8-import-order (plugin required)
N - pep8-naming (plugin required)
C4 - flake8-comprehensions (plugin required)

### Recommended Plugins for Extended Checks
pip install flake8-bugbear        # Additional bug and design problems (B-codes)
pip install flake8-docstrings     # Docstring checks (D-codes)
pip install flake8-import-order   # Import order (I-codes)
pip install pep8-naming           # PEP 8 naming conventions (N-codes)
pip install flake8-comprehensions # List/Dict/Set comprehension improvements (C4-codes)

### With flake8-bugbear (recommended for Black compatibility!)
extend-select = B,B950            # B950 is better than E501 for Black compatibility
extend-ignore = E501              # Disable E501 when B950 is active (B950 = 10% rule)


