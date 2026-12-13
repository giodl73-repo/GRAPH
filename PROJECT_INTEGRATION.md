# Portfolio project and workbench integration

Use `projects/<id>/` for a named project. Its directory contains its own source, build entry points, tests, licenses, and evidence. Register each import in [the project catalog](projects/catalog.json) using `portfolio.project-catalog.v1`.

| Field | Meaning |
| --- | --- |
| `id` | Stable, human-recognizable project ID used in the launcher URL |
| `label` | A short description of the project |
| `path` | Project directory relative to the destination repository root |
| `source` | Public destination source URL |
| `workbench` | Verified browser entry point, or null for a source-only project |

The [shared launcher](https://giodl73-repo.github.io/NETWORK/) uses the catalog to route browsers to independently built project workbenches. Keep the project's inputs, Rust/WASM module, evidence, and outputs together. A browser release needs an accessible title, a readiness or error state, and reproducible scenario or build provenance. Preserve existing workspace boundaries, source access rules, share URLs, and downloads.

For a cutover, pin the source tree, exercise the original project checks from the new directory, and verify the public route and one representative interaction. For a reusable crate, also exercise an existing downstream consumer. Record exceptions before declaring the cutover complete.

## Shared operating rules

Follow the [portfolio project-hosting standard](https://github.com/giodl73-repo/giodl73-repo/blob/main/docs/project-hosting-standard.md). Keep the [project index](projects/README.md), [catalog data](projects/catalog.json), and [review roles](.roles/ROLE.md) in sync. Record the validation command, source revision, result, and outstanding evidence for changed public contracts.

## Workbench acceptance

Apply [CHARTER's workbench contract](https://github.com/giodl73-repo/CHARTER/blob/main/contracts/workbenches.md)
to GRAPH releases. Record the public route, pinned fixture, expected domain
result, owning source revision, build receipt, commands, and observed evidence.

- Open the launcher and standalone entry at mobile width. Use the keyboard
  to run a project task once its runtime is ready.
- Run a fixture with a known failure. Verify input changes clear stale
  results, then restore the passing fixture and compare the download with
  the current native output.
- For a library boundary, exercise a pinned downstream consumer and record
  the version and result. Keep domain and interpretation limits with the
  project whose evidence is being inspected.

Use [RCOUNT's acceptance record](projects/acceptance/rcount.md) as the GRAPH
example. Apply equivalent fixture, recovery, and consumer checks to a CLI
or library release using its owning entry point.
