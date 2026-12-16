# RPLAN membership and acceptance

The host owns this record. Follow the [project entry point](../rplan/README.md)
and use the project review panel for verification and readiness decisions.

| Requirement | Fixture and exact steps | Expected outcome | Observed outcome and evidence |
|---|---|---|---|
| One useful task | In the published workbench, load Connected 3×3 and then Disconnected 3×3. Download the accepted report for each. | The reports distinguish the connected and disconnected examples. | The connected case passed. The disconnected case failed the native audit and included contiguity witnesses in the accepted report. |
| One failure and recovery | After the disconnected case, reload Connected 3×3 by keyboard. Also submit a malformed draft and restore the original editor text. | The connected report returns. The malformed draft leaves the last accepted report available. | Restoring the connected fixture reproduced the original report byte for byte. The malformed draft retained the accepted report and restoring the draft reproduced the same bytes. |

Tested revision: GRAPH `ffaf1555d02fc69d7254a5c1a31f76e79761fe06`, RPLAN tree `f5ea0aa9e7adec51a00c5de2ac868b1037897754`.
Reviewer and review date: Automated Chromium and native replay, December 16, 2026 UTC.
Decision and open evidence: The live replay passed at 390 × 844 and 1280 × 900
CSS pixels. From `projects/rplan`, `cargo test --locked --workspace` passed.
The [public receipt](https://giodl73-repo.github.io/GRAPH/rplan/build.json)
matched the published archive and WASM hashes. All 845 committed files in
the source ZIP matched the tested RPLAN tree. The synthetic audit covers
the supplied profile and example.

## Browser readiness

The [launcher](https://giodl73-repo.github.io/NETWORK/?portfolio=graph&project=RPLAN)
reports readiness after the first accepted native report is visible and
downloadable. The [embedded test](../rplan/browser/plan-workbench/tests/launcher-readiness.spec.js)
verifies keyboard retry, rejection of a malformed draft, retention of the
clearly identified accepted export, and byte-for-byte recovery after
restoring the original draft. The [published build record](https://giodl73-repo.github.io/GRAPH/rplan/build.json)
links the owning GRAPH revision and identifies the staged source archive.
