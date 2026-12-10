.PHONY: lint lint-python test build dogfood scrape release

SCRAPE := cd rules/external/scraper && uv run --locked
VERSION = $(shell cargo metadata --no-deps --format-version 1 | jq -r '.packages[0].version')

lint:
	cargo fmt --check
	cargo clippy --all-targets --config 'build.warnings="deny"'
	cargo doc --no-deps --config 'build.warnings="deny"'

lint-python:
	$(SCRAPE) ruff format --check .
	$(SCRAPE) ruff check .
	$(SCRAPE) flake8 .
	$(SCRAPE) ty check

test:
	cargo test

build:
	cargo build --release

dogfood:
	cargo run --quiet -- easy-peasy --drop-existing

scrape:
	$(SCRAPE) python wps.py
	$(SCRAPE) python clippy.py
	$(SCRAPE) python rustc.py
	$(SCRAPE) python rustdoc.py
	$(SCRAPE) python cargo.py

release:
	python3 .github/release_notes.py --check v$(VERSION)
	python3 .github/release_notes.py v$(VERSION) | git tag -a v$(VERSION) --cleanup=verbatim -F -
	git push origin v$(VERSION)
