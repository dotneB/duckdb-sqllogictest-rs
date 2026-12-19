install-hooks:
  git config core.hooksPath .githooks
  @echo "Git hooks installed (commit-msg: conventional titles, pre-push: just check)."

# Preview a release without executing it (dry-run is cargo-release's default)
release-preview level:
  cargo release {{ level }}

# Cut a release: bump version + commit locally (push = false in release.toml).
# Then: git branch release-v<version>, push it, open PR "chore: release <version>",
# squash-merge, tag the merge commit (git tag -a v<version>), push the tag.
# Crates.io publishing happens in the tag-triggered Release workflow.
cut-release level:
  cargo release {{ level }} --execute

debug:
  cargo build

release:
  cargo build --release

test: debug
  cargo test

test-release: release
  cargo test

check:
  cargo fmt --check
  cargo clippy -- -D warnings

check-fix:
  cargo fmt
  cargo clippy --fix

dev: check test

full: check test test-release

download-fixtures version:
  curl -L "http://community-extensions.duckdb.org/v{{version}}/windows_amd64/quack.duckdb_extension.gz" -o tests/fixtures/extensions/windows_amd64/quack.duckdb_extension.gz
  gunzip -f tests/fixtures/extensions/windows_amd64/quack.duckdb_extension.gz
  curl -L "http://community-extensions.duckdb.org/v{{version}}/linux_amd64/quack.duckdb_extension.gz" -o tests/fixtures/extensions/linux_amd64/quack.duckdb_extension.gz
  gunzip -f tests/fixtures/extensions/linux_amd64/quack.duckdb_extension.gz
  curl -L "http://community-extensions.duckdb.org/v{{version}}/osx_arm64/quack.duckdb_extension.gz" -o tests/fixtures/extensions/osx_arm64/quack.duckdb_extension.gz
  gunzip -f tests/fixtures/extensions/osx_arm64/quack.duckdb_extension.gz
