# RPLAN membership and acceptance

The host owns this record. Follow the [project entry point](../rplan/README.md)
and use the project review panel for verification and readiness decisions.

| Requirement | Fixture and exact steps | Expected outcome | Observed outcome and evidence |
|---|---|---|---|
| One useful task | Run the connected and disconnected synthetic examples and inspect the generated reports. | The report distinguishes the two examples. | The active wave records the default workbench export parity. The two-case replay remains pending. |
| One failure and recovery | Restore the connected example after inspecting the disconnected case. | The new report reflects the currently selected example. | Pending. |

Tested revision: Pending.
Reviewer and review date: Pending.
Decision and open evidence: Initial membership record. Complete any pending replay before making a readiness claim.

## Browser readiness

The [launcher](https://giodl73-repo.github.io/NETWORK/?portfolio=graph&project=RPLAN)
reports readiness after the first accepted native report is visible and
downloadable. The [embedded test](../rplan/browser/plan-workbench/tests/launcher-readiness.spec.js)
verifies keyboard retry, rejection of a malformed draft, retention of the
clearly identified accepted export, and byte-for-byte recovery after
restoring the original draft. The [published build record](https://giodl73-repo.github.io/GRAPH/rplan/build.json)
links the owning GRAPH revision and identifies the staged source archive.
