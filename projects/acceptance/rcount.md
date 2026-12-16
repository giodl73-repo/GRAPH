# RCOUNT membership and acceptance

The host owns this record. Follow the [project entry point](../rcount/README.md)
and use the project review panel for verification and readiness decisions.

| Requirement | Fixture and exact steps | Expected outcome | Observed outcome and evidence |
|---|---|---|---|
| One useful task | Open the [GRAPH-owned workbench](https://giodl73-repo.github.io/GRAPH/rcount/) at mobile width. Load **Summary · consistent counts** and choose **Verify & replay** by keyboard. | Native package consistency passes and includes `source_hash_match`. | Passed. The downloaded report matched the displayed native JSON. |
| One failure and recovery | Load **Source evidence · changed bytes fail**, run verification, then reload and verify the consistent summary. | A new package disables the prior export. The changed source fails its hash check and restoring the summary restores its report. | Passed. The recovered report matched the original bytes and the verification transcript matched the report's native transcript string. |
| Pinned RPLAN consumer | Run the locked RCOUNT workspace tests. The test `aggregate_districts_with_rplan_outputs_district_totals` exercises the existing CLI with the bundled plan. | District `SYN-D1` has 80 counted ballots and the output retains the RPLAN plan hash. | Passed among 279 workspace tests. RCOUNT uses RPLAN at GRAPH revision `e63b5a88f4a9c4bae3c0bc0d58164eb6015fd6b5`. |

Tested revision: GRAPH `d8ea202543303415a3095feac2de38763de1f508`.
The [live build receipt](https://giodl73-repo.github.io/GRAPH/rcount/build.json)
records staged commit `21ba58c039e6b006d745b3372eadb55fd2bfd7b3`. Reconstructing
it with the [staging script's inputs](../../tools/stage-workbench.sh) identifies
GRAPH release revision `2db6a49d2d965fff1dde0ef128634e9625118d56` and RCOUNT tree
`d4697154728c7c856edc29c4cebe9817ee580443`, also present at the tested revision.
The live WASM and source archive matched their receipt SHA-256 values.

Environment and tool versions: Chromium with Playwright 1.63.0 at 390 by
844 CSS pixels. Deployed Rust 1.95.0 and wasm-bindgen 0.2.127. Reproduce the
browser checks from TRACKER with `node scripts/check-workbench-ux.cjs <path-to-playwright>`.
Run `cargo test --locked --manifest-path projects/rcount/Cargo.toml --workspace`
from GRAPH.

Reviewer and review date: Automated portfolio check, 2026-12-13.
Decision and open evidence: The synthetic workflow verifies consistency
over supplied inputs. Source authenticity and election certification remain
outside the workbench's published scope.

## BISECT consumer replay

On GRAPH revision `b3a219aa2dc70d6b0d3b1eee4e89dd4107896401` and
[BISECT revision `933ab862`](https://github.com/giodl73-repo/BISECT/commit/933ab862676e1427f69d6bf4603d49878ecb3475),
run the existing CLI from each workspace root, using the same absolute
[GRAPH fixture path](../rcount/docs/examples/rcount-golden-packages/) in both:

    cargo run --quiet --locked -p rcount-cli -- verify <fixture-path> --format json

For `summary-basic` both CLIs exited 0. They passed jurisdiction contest
reconciliation and source hash verification. The package and manifest hashes
both read `sha256:2e8876b13333c5e2b11e1febe81850d9f310452c9b619132901a12c2a493f0e6`.
For `tampered-source` both CLIs exited 1. Their raw
`rcount-audit-transcript-v1` output matched byte for byte for each fixture.

The standalone workbench and [NETWORK launcher](https://giodl73-repo.github.io/NETWORK/?portfolio=graph&project=RCOUNT)
returned the same parsed transcripts by keyboard at 390 CSS pixels.
Reloading the valid example restored the exact browser transcript download.
Verified on Windows with Chromium on 2026-12-15. This replays the existing
BISECT snapshot against the two fixtures and leaves dependency migration
under the [family contract](../rcount/docs/family-contract.md).

## GRAPH release source

The public [build record](https://giodl73-repo.github.io/GRAPH/rcount/build.json)
identifies the staged RCOUNT commit and tree, plus the GRAPH revision that
owns that tree. The package build checks that the two trees match.
The [RCOUNT source ZIP](https://giodl73-repo.github.io/GRAPH/rcount/source.zip)
contains the exact staged project files. The complete archive linked from
the notice page carries the enclosing GRAPH workspace at its pinned revision.
