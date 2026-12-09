Changelog: for every user-facing change, add a concise bullet under `## Unreleased` in [CHANGELOG.md](CHANGELOG.md) (create the heading above the latest version if missing). Skip internal/tooling changes.

Release: rename `## Unreleased` to `## <version>` in [CHANGELOG.md](CHANGELOG.md), bump `version` in [Cargo.toml](Cargo.toml), merge, then run `make release` on `main`. [.github/workflows/release.yml](.github/workflows/release.yml) verifies the tag and changelog, publishes to crates.io via trusted publishing, and creates the GitHub Release from [CHANGELOG.md](CHANGELOG.md).
