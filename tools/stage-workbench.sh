#!/usr/bin/env bash
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
name="$1"
case "$name" in
    rline) revision=5af80eb1972df68614a319556e2e30d215b29257 ;;
    rplan) revision=5522fb72fcb747272fdd26848d44a2e51c51e9d4 ;;
    rcount) revision=17b69dfcc59947a4eb6a1a9fc8a7bb43306025b9 ;;
    *) echo "Unknown GRAPH workbench: $name" >&2; exit 1 ;;
esac
source_dir="${RUNNER_TEMP:?}/graph-$name-source"
tree="$(git -C "$root" rev-parse "HEAD:projects/$name")"
original_tree="$(git -C "$root" rev-parse "$revision^{tree}")"
graph_revision="$(git -C "$root" rev-parse HEAD)"
if [[ "$tree" != "$original_tree" ]]; then
    case "$name" in
        rplan) expected=$'M\tbrowser/plan-workbench/Cargo.lock\nM\tbrowser/plan-workbench/Cargo.toml\nM\tbrowser/plan-workbench/native-foundation.json\nM\tbrowser/plan-workbench/package-site.py\nM\tbrowser/plan-workbench/package.json\nM\tbrowser/plan-workbench/tests/delivery.spec.js\nA\tbrowser/plan-workbench/tests/launcher-readiness.spec.js\nM\tbrowser/plan-workbench/verify-foundation.py\nM\tbrowser/plan-workbench/web/app.js\nM\tcrates/rplan-audit/Cargo.toml\nM\tcrates/rplan-audit/src/profile.rs\nM\tcrates/rplan-cli/Cargo.toml\nM\tcrates/rplan-core/Cargo.toml\nA\tcrates/rplan-core/src/document.rs\nM\tcrates/rplan-core/src/lib.rs\nM\tcrates/rplan-io/Cargo.toml\nM\tcrates/rplan-io/src/lib.rs' ;;
        rline) expected=$'M\tcrates/rctx-core/Cargo.toml\nM\tcrates/rfacility-core/Cargo.toml\nM\tcrates/rgraph-core/Cargo.toml\nM\tcrates/rhist-cli/Cargo.toml\nM\tcrates/rhist-core/Cargo.toml\nM\tcrates/rhist-io/Cargo.toml\nM\tcrates/rline-cli/Cargo.toml\nM\tcrates/rline-core/Cargo.toml\nM\tcrates/rmath-core/Cargo.toml\nM\tcrates/ropt-core/Cargo.toml\nM\tcrates/rstat-core/Cargo.toml\nA\ttests/browser/launcher-readiness.spec.js\nM\tweb/adapter/Cargo.toml\nM\tweb/app.js' ;;
        rcount)
            expected=$'M\tCargo.lock\nM\tCargo.toml\nM\tbrowser/package-workbench/Cargo.lock\nM\tbrowser/package-workbench/Cargo.toml\nM\tbrowser/package-workbench/package-site.py\nM\tbrowser/package-workbench/src/lib.rs\nM\tbrowser/package-workbench/tests/workbench.spec.js\nM\tbrowser/package-workbench/verify-source.py\nM\tbrowser/package-workbench/web/app.js\nM\tbrowser/package-workbench/web/worker.js\nM\tcontext/waves/2026-11-02-package-workbench/native-foundation.json\nM\tcrates/rcount-audit/Cargo.toml\nM\tcrates/rcount-audit/examples/write_summary_basic_transcript.rs\nM\tcrates/rcount-audit/src/lib.rs\nM\tcrates/rcount-audit/tests/package_reader.rs\nM\tcrates/rcount-cli/Cargo.toml\nM\tcrates/rcount-cli/src/main.rs\nA\tcrates/rcount-contract/Cargo.toml\nA\tcrates/rcount-contract/src/audit_transcript.rs\nA\tcrates/rcount-contract/src/district_transcript.rs\nA\tcrates/rcount-contract/src/error.rs\nA\tcrates/rcount-contract/src/hash.rs\nA\tcrates/rcount-contract/src/lib.rs\nA\tcrates/rcount-contract/src/package.rs\nM\tcrates/rcount-core/Cargo.toml\nM\tcrates/rcount-core/src/lib.rs\nM\tcrates/rcount-district/Cargo.toml\nM\tcrates/rcount-district/examples/district_aggregation_rplan.rs\nM\tcrates/rcount-district/examples/multi_election_harness.rs\nM\tcrates/rcount-district/examples/multi_election_negative_harnesses.rs\nM\tcrates/rcount-district/src/lib.rs\nM\tcrates/rcount-io/Cargo.toml\nM\tcrates/rcount-io/examples/summary_basic_package.rs\nM\tcrates/rcount-io/src/lib.rs\nM\tcrates/rcount-rhist/Cargo.toml\nM\tcrates/rcount-rhist/src/lib.rs\nM\tcrates/rcount-stats/Cargo.toml\nM\tscripts/check-native-foundation.py' ;;
        *) echo "Unexpected change to $name since import" >&2; exit 1 ;;
    esac
    test "$(git -C "$root" diff --no-renames --name-status "$original_tree" "$tree")" = "$expected"
    date="$(git -C "$root" show -s --format=%cI "$graph_revision")"
    revision="$(printf '%s source from GRAPH revision %s\n' "${name^^}" "$graph_revision" |
        GIT_AUTHOR_NAME='GRAPH Pages' GIT_COMMITTER_NAME='GRAPH Pages' \
        GIT_AUTHOR_EMAIL='graph-pages@example.invalid' GIT_COMMITTER_EMAIL='graph-pages@example.invalid' \
        GIT_AUTHOR_DATE="$date" GIT_COMMITTER_DATE="$date" \
        git -C "$root" commit-tree "$tree" -p "$revision")"
fi
test "$(git -C "$root" rev-parse "$revision^{tree}")" = "$tree"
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
        python "$root/tools/qualify-rline-receipt.py" dist/RLINE "$graph_revision" "$tree" "$revision"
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
        RPLAN_GRAPH_OWNER_REVISION="$graph_revision" python "$adapter/package-site.py"
        python "$adapter/verify-release.py"
        python "$adapter/verify-source.py" --bindgen "$RUNNER_TEMP/graph-bindgen/wasm-bindgen"
        cargo test --workspace --locked
        site=target/plan-release/RPLAN
        ;;
    rcount)
        adapter=browser/package-workbench
        python scripts/check-native-foundation.py
        python "$adapter/verify-shared-lock.py"
        cargo fmt --manifest-path "$adapter/Cargo.toml" -- --check
        cargo test --manifest-path "$adapter/Cargo.toml" --all-targets --locked
        cargo clippy --manifest-path "$adapter/Cargo.toml" --all-targets --locked --no-deps -- -D warnings
        python "$adapter/build-prototype.py" --bindgen "$RUNNER_TEMP/graph-bindgen/wasm-bindgen"
        (cd "$adapter"; npm ci --ignore-scripts; npx playwright install --with-deps chromium; npm run test:pages)
        RCOUNT_GRAPH_OWNER_REVISION="$graph_revision" python "$adapter/package-site.py"
        python "$adapter/verify-release.py"
        python "$adapter/verify-source.py" --bindgen "$RUNNER_TEMP/graph-bindgen/wasm-bindgen"
        cargo test --workspace --locked
        site=target/package-release/RCOUNT
        ;;
esac
mkdir -p "$root/dist/graph/$name"
cp -a "$site/." "$root/dist/graph/$name/"
