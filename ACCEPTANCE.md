# GRAPH acceptance record

GRAPH hosts reusable graph, district-plan, and election-audit tools. The
[project index](projects/README.md) links each workbench and its source.
RCOUNT provides the representative workflow for replaying a synthetic
count package and inspecting its findings.

## Verification

| Requirement | Fixture and exact steps | Expected outcome | Observed outcome and evidence |
| --- | --- | --- | --- |
| One useful task | Open [RCOUNT](https://giodl73-repo.github.io/GRAPH/rcount/) at mobile width, load **Summary · consistent counts**, and choose **Verify & replay** by keyboard. | Native verification passes and includes `source_hash_match`. | Passed. The downloaded report matched the displayed native JSON. |
| One failure and recovery | Verify **Source evidence · changed bytes fail**, then restore and verify the consistent summary. | The old download clears on input change. Verification detects the hash mismatch. Restoring the first fixture restores its original report. | Passed. The recovered report matched the original bytes and the transcript matched the native report. |
| Downstream compatibility | Run `cargo test --locked --manifest-path projects/rcount/Cargo.toml --workspace aggregate_districts_with_rplan_outputs_district_totals`. | The synthetic district SYN-D1 has 80 counted ballots and retains the RPLAN plan hash. | The pinned RPLAN integration test passed on the tested revision. |

The [RCOUNT project record](projects/acceptance/rcount.md) links the published
build receipt, staged source revision, and exact WASM and source hashes.

Tested revision: GRAPH `15c839b3d11bf91802581047b083f35cc6847672`. Its RCOUNT tree matches the previously verified deployment tree `d4697154728c7c856edc29c4cebe9817ee580443`.

Environment and tool versions: Mobile Chromium via Playwright 1.63.0 at 390 by 844 CSS pixels. The live build used Rust 1.95.0 and wasm-bindgen 0.2.127.

Reviewer and review date: Automated portfolio verification, 2026-12-13.

Decision and open evidence: The package consistency and pinned consumer checks passed. The synthetic fixture establishes consistency over supplied inputs. Source authenticity and election certification remain outside RCOUNT's published scope.
