#!/usr/bin/env bash
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
name="$1"
case "$name" in
    rline) revision=5af80eb1972df68614a319556e2e30d215b29257 ;;
    rplan) revision=5522fb72fcb747272fdd26848d44a2e51c51e9d4 ;;
    *) echo "Unknown GRAPH workbench: $name" >&2; exit 1 ;;
esac
source_dir="${RUNNER_TEMP:?}/graph-$name-source"
test "$(git -C "$root" rev-parse "HEAD:projects/$name")" = "$(git -C "$root" rev-parse "$revision^{tree}")"
git -C "$root" worktree add --detach "$source_dir" "$revision"
cd "$source_dir"
export CARGO_TARGET_DIR="$RUNNER_TEMP/graph-$name-target"
export PATH="$RUNNER_TEMP/graph-bindgen:$PATH"

cargo fmt --all --check
cargo test --locked --workspace
case "$name" in
    rline)
        cargo build --locked --release
        cargo run --locked -p rline-cli -- manifest
        cargo run --locked -p rhist-cli -- --help
        cargo doc --locked --no-deps
        cargo test --locked --manifest-path web/adapter/Cargo.toml --all-features
        cargo fmt --manifest-path web/adapter/Cargo.toml --check
        cargo clippy --locked --manifest-path web/adapter/Cargo.toml --all-features --all-targets -- -D warnings
        cargo clippy --locked --manifest-path web/adapter/Cargo.toml --lib --features wasm --target wasm32-unknown-unknown -- -D warnings
        npm ci --fetch-retries=1 --fetch-timeout=60000
        npx playwright install --with-deps chromium
        python -B tools/build-pages.py
        python -c "import json; assert not json.load(open('dist/RLINE/provenance.json'))['dirty']"
        npm run test:pages
        site=dist/RLINE
        ;;
    rplan)
        adapter=browser/plan-workbench
        cargo clippy --workspace --all-targets --locked -- -D warnings
        cargo clippy -p rplan-core -p rplan-io -p rplan-audit --lib --target wasm32-unknown-unknown --locked -- -D warnings
        cargo run -p rplan-cli --locked -- --help
        cargo fmt --manifest-path "$adapter/Cargo.toml" -- --check
        cargo test --manifest-path "$adapter/Cargo.toml" --all-targets --locked
        cargo clippy --manifest-path "$adapter/Cargo.toml" --all-targets --locked -- -D warnings
        cargo clippy --manifest-path "$adapter/Cargo.toml" --lib --target wasm32-unknown-unknown --locked -- -D warnings
        python "$adapter/build-prototype.py" --bindgen "$RUNNER_TEMP/graph-bindgen/wasm-bindgen"
        python "$adapter/rehearse-consumer.py"
        (cd "$adapter"; npm ci; npx playwright install --with-deps chromium; npm run test:pages)
        python "$adapter/package-site.py"
        python "$adapter/verify-release.py"
        python "$adapter/verify-source.py" --bindgen "$RUNNER_TEMP/graph-bindgen/wasm-bindgen"
        cargo test --workspace --locked
        site=target/plan-release/RPLAN
        ;;
esac
mkdir -p "$root/dist/graph/$name"
cp -a "$site/." "$root/dist/graph/$name/"
