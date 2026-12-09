# Changelog

All notable changes to easy-peasy-rust are documented in this file.

## Unreleased

- Allow `clippy::must_use_candidate` in the preset while keeping `clippy::return_self_not_must_use` enabled ([#82](https://github.com/skatromb/easy-peasy-rust/pull/82))

## 1.100.1

- Remove lints and settings the preset no longer sets from `# easy-peasy:` blocks; ask first with `-i` ([#75](https://github.com/skatromb/easy-peasy-rust/issues/75))
- End preset blocks only on a blank line so custom lints below stay intact

## 1.100.0

- Support Rust 1.100
- Enable `cargo` lints (`pedantic`, `non_kebab_case_features`, `non_kebab_case_packages`) on Rust 1.100+ ([#68](https://github.com/skatromb/easy-peasy-rust/issues/68))
- Enable `rustdoc` `all` lints without `missing_crate_level_docs` (run with `cargo doc --workspace --no-deps`) ([#67](https://github.com/skatromb/easy-peasy-rust/issues/67))

## 1.99.7

- Write `min-ident-chars-threshold = 2` only from Rust 1.99 ([#49](https://github.com/skatromb/easy-peasy-rust/issues/49))
- Rename `--diff` to `--check` (fails only on what a plain run would change; `--diff` remains a hidden alias)
- Drop the `# easy-peasy: yours` header above custom lints and remove existing ones on the next run
- Add a before/after example to README

## 1.99.6

- Add `clippy.toml` settings: `check-incompatible-msrv-in-tests`, `enum-variant-name-threshold = 2`, `struct-field-name-threshold = 2`, `pub-underscore-fields-behavior = "AllPubFields"`, `lint-commented-code = true`
- Soften `arithmetic_side_effects`, `cast_abs_to_unsigned`, `unchecked_time_subtraction` to `warn`, and `let_underscore_drop` to `allow`
- Document every default lint, clippy setting, edition migration group, and WPS mapping verdict
- Add the `style: easy-peasy` README badge and publish GitHub Releases on tags

## 1.99.5

- Lay out installed lints in grouped `# easy-peasy:` preset blocks

## 1.99.4

- Group CLI output under file headers

## 1.99.3

- Ask once per preset block instead of per lint and prompt before replacing custom settings
- Restore `--drop-existing` and keep missing lints in their preset blocks

## 1.99.2

- Sync only lints supported by the workspace Rust toolchain
- Add `--diff` flag to preview preset drift
- Lower `too-many-lines-threshold` to 20, enable `semicolon_inside_block`, and lint public items like private ones
- Keep section headers without inline preset comments when installing

## 1.99.1

- Default to yes in interactive prompts and rename `--overwrite` to `--yes`

## 1.99.0

- Initial release: `cargo easy-peasy` CLI installing opinionated `rustc` and `clippy` lint presets into `Cargo.toml` and `clippy.toml`
