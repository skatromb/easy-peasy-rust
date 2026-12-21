set quiet
set shell := ['bash', '-euo', 'pipefail', '-c']
set script-interpreter := ['bash', '-euo', 'pipefail']

uv := "uv run --locked"

# List available recipes.
[private]
default:
    just --list --unsorted

# Format check, clippy and rustdoc with warnings denied.
lint:
    cargo fmt --check
    cargo clippy --all-targets --config 'build.warnings="deny"'
    cargo doc --no-deps --config 'build.warnings="deny"'

# Lint and type-check the scraper Python code.
[working-directory('rules/external/scraper')]
lint-python:
    {{ uv }} ruff format --check .
    {{ uv }} ruff check .
    {{ uv }} flake8 .
    {{ uv }} ty check

# Run Rust tests.
test:
    cargo test

# Build release binary.
build:
    cargo build --release

# Mirror rules/lints.toml into Cargo.toml.
dogfood:
    cargo run --quiet -- easy-peasy --drop-existing

# Refresh rules/external listings from upstream docs.
[working-directory('rules/external/scraper')]
scrape:
    {{ uv }} python wps.py
    {{ uv }} python clippy.py
    {{ uv }} python rustc.py
    {{ uv }} python rustdoc.py
    {{ uv }} python cargo.py

# Cut and push annotated tag `vX.Y.Z` matching Cargo.toml.
[script]
release:
    version=$(cargo metadata --no-deps --format-version 1 | jq -r '.packages[0].version')
    python3 .github/release_notes.py --check "v$version"
    python3 .github/release_notes.py "v$version" | git tag -a "v$version" --cleanup=verbatim -F -
    git push origin "v$version"
