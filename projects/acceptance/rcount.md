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
