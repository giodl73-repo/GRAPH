# Pulse 01 · Workspace foundation and intake

The [project catalog](../../../../projects/README.md) records the source pins and their standalone project paths. The [role panel](../../../../.roles/ROLE.md) and [scoped license](../../../../LICENSE.md) govern subsequent changes.

## Validation

- \`cargo test --locked --manifest-path projects/rcount/Cargo.toml --workspace\`
- \`git diff --check\`
- Verify all changed relative Markdown targets and catalog entries.
- Exercise the affected project's documented original validation when changing its workbench or outputs.

ZONES and RCOUNT passed against the existing upstream commits served by GRAPH. BISECT is a candidate for a separate adapter check.
