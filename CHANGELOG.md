# Changelog

All notable changes to easy-peasy-rust are documented in this file.

## Unreleased

- Remove the `[path]` CLI argument so `rustup` always resolves the target workspace's Rust toolchain; run `cargo easy-peasy` from inside the crate or workspace

## 1.101.1

- Update yanked `serde`, `serde_core`, and `serde_derive` from `1.0.229` to `1.0.230` in `Cargo.lock`

## 1.101.0

- Support Rust 1.101
- Enable `clippy::deprecated_attributes_without_note` and `clippy::must_use_without_reason` as `warn`

## 1.100.2

- Allow `clippy::must_use_candidate` in the preset because it is too spammy. `clippy::return_self_not_must_use` is kept ([#82](https://github.com/skatromb/easy-peasy-rust/pull/82))

## 1.100.1

- Remove lints and settings the preset no longer sets from `# easy-peasy:` blocks; ask first with `-i` ([#75](https://github.com/skatromb/easy-peasy-rust/issues/75))
- End preset blocks only on a blank line; keep custom lints below the blocks, after a blank line, or a default run removes them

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
- Add the `style: easy-peasy` README badge

## 1.99.5

- Lay out installed lints in grouped `# easy-peasy:` preset blocks

## 1.99.4

- Group CLI output under file headers

## 1.99.3

- Apply changes without prompting by default, remove `--yes`, and add `-i`/`--interactive` to prompt once per preset block and before replacing custom settings
- Change `--drop-existing` to apply the whole preset (or flip the default answer with `-i`), and make `--diff` exit with code 1 on drift
- List `restriction` lints individually instead of enabling the whole group, drop `get_unwrap`, `missing_asserts_for_indexing`, and `inline_asm_x86_intel_syntax`, and add `entry`/`entries` to `disallowed-names`

## 1.99.2

- Sync only lints supported by the workspace Rust toolchain (down to Rust 1.50)
- Add `--diff` flag to preview preset drift
- Lower `too-many-lines-threshold` to 20, allow `semicolon_outside_block`, lint public items like private ones, allow `dbg!`/`print!` in tests, enable `upper-case-acronyms-aggressive`, and disallow `yes`
- Keep section headers without inline preset comments when installing

## 1.99.1

- Default to yes in interactive prompts and rename `--overwrite` to `--yes`

## 1.99.0

- Initial release: `cargo easy-peasy` CLI installing opinionated `rustc` and `clippy` lint presets into `Cargo.toml` and `clippy.toml`
