# Flask-Todolist — task runner
# Requires: https://github.com/casey/just

set dotenv-load := false

# List all available recipes
[private]
default:
    @just --list

# Run the full local CI gate (security, lint, format, typecheck, deps, test)
check:
    just security
    just lint
    just format-check
    just typecheck
    just deps
    just test

# Check workflow permissions, dependency updates, and hooks
security:
    uv run --locked zizmor --offline --strict-collection --pedantic .github .pre-commit-config.yaml

# Run the test suite
test:
    uv run --locked pytest -v

# Run ruff linter
lint:
    uv run --locked ruff check .

# Run ruff linter with auto-fix
fix:
    uv run --locked ruff check --fix .
    uv run --locked ruff format .

# Check formatting without modifying files
format-check:
    uv run --locked ruff format --check .

# Format all files
format:
    uv run --locked ruff format .

# Run ty type checker
typecheck:
    uv run --locked ty check

# Run deptry dependency check
deps:
    uv run --locked deptry .

# Upgrade all dependencies and sync
update:
    uv lock --upgrade
    uv sync --locked

# Run the Flask development server
run:
    APP_CONFIG=development uv run --locked flask run

# Open a Flask shell
shell:
    uv run --locked flask shell

# Replace all data in the development database with sample data
db:
    APP_CONFIG=development uv run --locked flask fill-db

# Clean generated/cache directories
clean:
    find . -type d -name "__pycache__" -exec rm -rf {} +
    find . -type d -name ".pytest_cache" -exec rm -rf {} +
    find . -type d -name ".ruff_cache" -exec rm -rf {} +
    find . -type d -name ".mypy_cache" -exec rm -rf {} +
    find . -type f -name "*.pyc" -delete
