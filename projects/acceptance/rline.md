# RLINE membership and acceptance

The host owns this record. Follow the [project entry point](../rline/README.md)
and use the project review panel for verification and readiness decisions.

| Requirement | Fixture and exact steps | Expected outcome | Observed outcome and evidence |
|---|---|---|---|
| One useful task | Run the default graph example in the GRAPH-owned workbench and export the result. | The example completes and provides a JSON result. | The public GRAPH workbench started and exported rline-graph-report.json. Distances were 0, 2, 5, 6, and null. |
| One failure and recovery | Introduce an invalid input and then reload the default example. | The invalid input yields a diagnostic and the restored example runs again. | An out-of-range source emitted RLINE-WEB-SOURCE, hid the prior results, and disabled the report download. Restoring the sample reproduced the expected distances. |

Tested revision: 5af80eb1972df68614a319556e2e30d215b29257, confirmed in the deployed RLINE provenance.
Environment and tool versions: Live GRAPH workbench, Edge 158.0.4370.61. Sample and invalid source were synthetic.
Reviewer and review date: Integrating agent, 2026-12-09.
Decision and open evidence: The public sample and recovery replay passed. This evidence covers the named fixture and deployed revision.

## Browser readiness

The [launcher](https://giodl73-repo.github.io/NETWORK/?portfolio=graph&project=RLINE)
reports readiness after the five-node native report renders and can be
downloaded. The [embedded test](../rline/tests/browser/launcher-readiness.spec.js)
forces startup failure, retries by keyboard, rejects malformed graph JSON,
and recovers the exact baseline report after reset. The
[published provenance](https://giodl73-repo.github.io/GRAPH/rline/provenance.json)
identifies the staged source, its Git tree, and the owning GRAPH revision.
The release verifies every source ZIP file and the public license against
that tree and records SHA-256 hashes for the ZIP, WASM, and JavaScript bindings.
