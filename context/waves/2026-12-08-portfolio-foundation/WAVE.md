# Portfolio foundation and project intake

Establish one recognizable home for reusable graph, district-plan, and election-audit crates while preserving each project's validation, source, and publication contracts.

| Pulse | Scope | Status |
| --- | --- | --- |
| [01](pulses/pulse-01.md) | Workspace governance and imports | Verified |
| 02 | Shared catalog and browser integration | Verify changed routes with the shared launcher |
| 03 | Follow-up consumer compatibility | Check the affected project and its downstream consumers before changing public contracts |

The [review panel](../../../.roles/ROLE.md) owns release and contract decisions. Keep crate APIs independently usable. Preserve pinned graph algorithms and election validation behavior.

## Active workbench releases

RLINE and RPLAN are built from their pinned source trees in GRAPH Pages. The
archived and GRAPH-owned workbenches both loaded WASM, ran their default example,
and exported matching JSON. Keep the historic links reachable.

The RCOUNT release candidate records the GRAPH-pinned Cargo.toml and Cargo.lock
hashes in its native foundation. It retains the other 809 protected entries.
The shared native/browser version check and 279 native tests passed locally.
GRAPH packaging takes the verified active tree, keeps the original RCOUNT
commit as its parent, and records the owning GRAPH revision in the source commit.

RCOUNT's GRAPH qualification passed native, WASM, browser and source replay
checks. The old and new browser URLs produced matching report JSON for the same
public sample. The catalog now points to the active GRAPH route.

## Project membership contract

On base 6c4acfda0217e57c1bdcabe81a9fb24bcd1cb61a, the host enabled CHARTER's structural catalog membership
contract. Running the Rust CHARTER check verified all 3
members, including project review ownership and acceptance record paths.
Initial host-owned records link the project entry points and record the
expected task and recovery checks. Runtime evidence and owner readiness
remain governed by the project records.

## Hosted membership and acceptance replay

The pull request [membership workflow](../../../.github/workflows/project-membership.yml)
uses CHARTER a6d019694d8c7fced17c5fe73ae93d9f1f36cf58 and locked Cargo dependencies.
The first hosted membership check passed. The [RLINE acceptance record](../../../projects/acceptance/rline.md)
records the task and failure recovery replay, including the tested revision.

## Reader entry points

At base `97f4416e798cb18c4ebaae17ded67daff19baed9`, the root README links
RLINE, RPLAN, and RCOUNT to their public examples. Loaded **Blocked edge**
and ran **Inspect graph** in the public RLINE workbench. The native result
rendered a dashed SouthÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“West edge and an isolated node. The screenshot
records the browser output for that example.

## CHARTER workbench acceptance pilot

On GRAPH base `d8ea202`, the [integration contract](../../../PROJECT_INTEGRATION.md#workbench-acceptance)
adds project fixture, failure recovery, exact output, and pinned consumer
evidence. The [RCOUNT record](../../../projects/acceptance/rcount.md) retains
the mobile consistency check, changed-source failure, exact download
recovery, and the locked RPLAN consumer check. The deployed package's WASM
and source archive hashes matched the published receipt. All three projects
passed native CHARTER membership and launcher catalog parity.

## Repository acceptance evidence

The [GRAPH acceptance record](../../../ACCEPTANCE.md) anchors the mobile RCOUNT
task and recovery to the unchanged deployed project tree at base `15c839b3`.
The locked RPLAN consumer test passed again on that base.

## RCOUNT launcher readiness

RCOUNT runs a fixed incomplete synthetic package through the Rust verifier.
The expected native failure and unavailable replay confirm that the engine
can return a diagnostic before it signals readiness. Reader-selected package
consistency remains in the workbench. The embedded browser test forces startup
failure and retry, verifies a changed-source finding, and checks that restoring
the consistent sample restores the exact report.

## RLINE launcher readiness

The [RLINE acceptance record](../../../projects/acceptance/rline.md)
covers the first downloadable graph report, keyboard retry, and exact
baseline recovery after malformed input. GRAPH publishes the reviewed
source before NETWORK enables the readiness signal.

## RPLAN launcher readiness

The [RPLAN acceptance record](../../../projects/acceptance/rplan.md)
covers the first downloadable accepted report, keyboard retry, and
the boundary between the current draft and accepted exports. The staged
software archive tracks the exact RPLAN tree. Hosted provenance links
the owning GRAPH revision.

## RCOUNT downstream consumer acceptance

At GRAPH `b3a219aa`, the [RCOUNT consumer replay](../../../projects/acceptance/rcount.md#bisect-consumer-replay)
verified that the GRAPH and BISECT CLIs produce identical transcripts
for the valid summary and tampered source. The standalone browser and
NETWORK launcher agreed with the native transcript fields and restored
the original download after recovery.

RCOUNT's package build now binds the staged tree to the owning GRAPH
revision. Its notice page links the exact RCOUNT source ZIP and the pinned
GRAPH workspace archive through the published build record.

## RLINE release provenance

The host verifies the RLINE ZIP and license against the staged Git tree,
then records the owning GRAPH revision and checksums in the existing
[public receipt](https://giodl73-repo.github.io/GRAPH/rline/provenance.json).
The local qualification passed against the live package and rejected a
deliberately altered license.

## GRAPH workbench acceptance replay

At `ffaf1555`, the three live workflows passed at mobile and desktop
widths. The public archive files matched the three project trees and
the WASM digests matched the receipts. RPLAN's disconnected fixture
returned a native contiguity failure with witnesses, and loading the
connected fixture restored the original report bytes. The locked RPLAN
workspace tests passed. The updated acceptance record cleared the three
missing CHARTER items. All three project membership checks passed.

## RPLAN BICK boundary candidate

On GRAPH base 54f96f6dc20a8d8abbc5cb9c84e537bd210637c8, BICK reports
four native normal workspace dependency edges, down from five. Shared
document types now live with the plan domain model in rplan-core.
rplan-io re-exports them under their existing paths. Audit accepts the
same document type and keeps rplan-io as a dev dependency for its fixtures.
The CLI and WASM adapters keep their existing calls. Rust reflection can
observe the new defining path of the document types.

Locked offline native workspace and workbench tests passed. The locked
offline wasm32-unknown-unknown library build passed. Candidate native and
Node WASM responses matched the earlier bakeoff's baseline WASM bytes for
the connected and disconnected samples and both jurisdiction and year
mismatch cases. The parser-only rebuild measurement in CHARTER was for
the earlier scalar-input candidate.

## RLINE BICK role review

On GRAPH base c09e58d3202d0f6dbe6eca9a19432599cc5a5541, RLINE's
rctx-core is a kit. It exposes reusable context, hashing and crosswalk
verification primitives with zero workspace dependencies. RHIST's lineage
verifier is an implementation that consumes these primitives. Declaring both
roles removes the inferred rhist-core to rctx-core finding while preserving
the actual Cargo edge. The rhist-io to rhist-core finding remains for API
review because the I/O crate calls verification and hashing behavior.

Pinned Rust 1.95.0 locked offline workspace and all-features workbench
adapter tests passed. BICK advisory replay retained one dependency finding.
The change is Cargo metadata only.

## RCOUNT statistics role

On GRAPH base 765b093a5e1b010cafb4bd439ca489a5a38dc362, rcount-stats
provides deterministic statistical primitives and has zero internal
dependencies. Declare it as a kit and update only its protected manifest hash.
All 811 protected entries verify. Rust 1.95.0 locked offline native workspace
and workbench tests passed. BICK findings fell from seven to six. All eleven
production workspace edges remain, and the analysis behavior is unchanged.


## RPLAN BICK role declarations and Pages source qualification

On GRAPH base e2cc588, RPLAN declares the core contract, I/O and audit
implementations, and CLI and workbench entry points. BICK enforcement
passed in both workspaces. The browser path dependencies and mixed target
remain advisory. Locked offline tests passed with 70 native and nine
browser tests.

Pages accepts the exact reviewed path deltas from the original import pins
for RPLAN, RLINE, and RCOUNT. The comparison matched all three staged
trees. Hosted workbench builds and deployment remain pending.


## RPLAN foundation qualification after the BICK merge

GRAPH run 50196655288 passed RLINE and RCOUNT and stopped RPLAN at the
archived audit manifest hash. Record eight exact reviewed file hashes from
3322994 alongside the archive hashes, covering the prior audit boundary
refactor and the role declarations. The verifier checks the reviewed
files and preserves the archived checks for all other entries.

Local verification passed in the checkout and an isolated copy. Changes
to a reviewed manifest, the extracted document source, and the archived
license each failed verification. Pages staging includes the two
qualification files. The hosted replay is pending.


## Workbench validation before merge

On GRAPH base c7b938b, changes to workbenches and staging run the existing
build matrix on pull requests to main. Build jobs use read-only contents
permissions and do not keep checkout credentials. Pull-request runs have
separate concurrency groups. Pages deployment runs from main only.

Local YAML parsing verified matching push and pull-request path filters,
all three build targets, and the release condition. The hosted pull-request
matrix qualifies the workflow change.

## RLINE BICK enforcement

On the GRAPH RPLAN-role checkpoint, the RLINE manifest and facility schema
are contracts. RHIST's schema, canonical hashing and package validation
form the lineage contract used by the I/O implementation. The graph,
optimization, statistics and math kernels are kits. Their generic traits
stay with the algorithms they parameterize. The CLIs and browser adapter
declare binary roles.

BICK enforcement passed for the native workspace and browser adapter.
Locked offline Rust 1.95.0 workspace and all-feature adapter tests passed.
The adapter retains the reviewed graph path and mixed-target advisories.
The Pages source path check includes the approved manifest edits.

## RCOUNT ledger contract in GRAPH

On GRAPH base 3322994, rcount-contract owns the ledger and evidence types.
The core verifier re-exports the types. The RHIST adapter uses the contract
in production and the verifier only for test fixtures. The foundation
checker reconstructs the old declaration placement and the old bridge
import when comparing them with the archived source hashes.

The checker verified all 811 protected entries. Core and bridge tests
passed (74 tests), and the browser workbench passed 12 tests. BICK reports
no disallowed normal dependencies for core or bridge. Other RCOUNT crate
boundaries remain under review.

## RCOUNT consumes the reviewed GRAPH RLINE and RPLAN revision

The RCOUNT ledger-contract candidate updates rctx-core, rhist-core,
rplan-core, and rplan-io to the merged GRAPH revision b1cbc7c. The old
RLINE and RPLAN pins were 7a612a3 and e63b5a8. The lockfile changes only
the four resolved source identifiers. Verified all 811 foundation
entries with the new lock and manifest. All 279 locked offline native
workspace tests passed with Rust 1.95.0.

## RCOUNT canonical hashing contract

On GRAPH base 54a3109, the RCOUNT contract owns canonical JSON hashing,
record hashes, package content hashes, and their domain prefixes.
The core functions keep their original signatures and error variant.
No fixture files or resolved third-party versions changed.

The native foundation verifier pins the reviewed split files, retains
the sampler portability check, and checks the original test module
separately. The archived test bytes match the new tree. All 815
foundation entries and the shared native/browser dependency versions
verified. Locked offline validation passed 279 native workspace tests
and 12 browser adapter tests. Hosted release replay remains pending.

## RCOUNT fixture verification at the entry point

On the canonical-hash checkpoint bdb9cbd, rcount-contract owns the
shared error and hash encoding. rcount-core re-exports the existing
types and functions. Package I/O now depends on the ledger contract
in production and uses verification only in tests. The summary-basic
example reads the written package and invokes both checks explicitly,
replacing the fixture-only I/O helper.

BICK confirms the production verifier edge is gone. The original
core and I/O test modules remain byte-identical and all 817 foundation
entries pass. The native and browser locks retain their resolved
dependency versions. Hosted release replay remains pending.

## RCOUNT audit transcript contract

At GRAPH fbbdb03, native and browser verifiers shared audit transcript
and replay records through rcount-audit. Move the version and serializable
record definitions to rcount-contract. Keep their original rcount-audit
imports available as re-exports. The records can now be read without
linking the verifier or package reader.

The moved definitions retain their fields and serialization attributes.
All 51 locked audit tests passed, including filesystem and memory
transcript equality across the golden packages. The browser workbench
passed its locked wasm32-unknown-unknown check. The audit implementation
still uses the core verifier and reader.

## RCOUNT package storage contract

Move the package manifest, source index, hash summary, and read-only
PackageReader interface from rcount-io into rcount-contract. Retain all
existing rcount-io import paths as re-exports. The filesystem backend,
decoding, and hash checks stay in the storage implementation. The audit
crate uses the manifest and reader types directly from the contract.

The locked audit and I/O packages passed 102 tests, and the locked browser
workbench passed its wasm32-unknown-unknown check.

## RCOUNT workspace role review

Declare the RCOUNT CLI and browser package as entry points. Audit and
district aggregation own implementations. The browser workspace passes
BICK enforcement. The native workspace now has a role for every package,
with four remaining implementation-to-implementation dependencies from
audit and district aggregation to core and I/O.

Locked Cargo metadata passed in both workspaces. The native foundation
and the exact RCOUNT Pages source allowlist both passed.

## RCOUNT audit method identifiers

At GRAPH 07a05ba, some wire-level method identifiers still lived in the
core verifier. Move all twelve remaining method constants into the
RCOUNT contract alongside the existing Minerva and Athena identifiers.
Existing rcount-core imports still resolve through its contract re-export.
Audit imports identifiers, record types, and hashes directly from the
contract. It still uses the core verifier for validation behavior.

All 279 locked workspace tests and the browser WASM check passed.
The native foundation verifier matched all 819 protected entries.

### RCOUNT district aggregation transcript

On GRAPH base b53dd68, move the serialized district aggregation transcript, its check and total records, and its version identifier to rcount-contract. The district implementation re-exports the same public names. It consumes ledger records and hashing directly from the contract and still uses core verification and native IO.

The RCOUNT workspace passed 279 native tests. The browser workbench passed a locked wasm32 check, and both the shared lock verification and all 820 foundation hashes passed. Hosted workbench checks are pending.

## RCOUNT district input composition

On GRAPH base 14c3065, the CLI now reads the package, plan and optional
context before invoking district aggregation. Rust callers of the removed
path convenience function can load those inputs and call
`aggregate_package_districts`. The examples retain rcount-io as a development
dependency. The lockfile and fixture hashes are unchanged.

All 279 Rust tests passed with Rust 1.95.0 and
`cargo test --locked --offline --manifest-path projects/rcount/Cargo.toml --workspace --all-targets`.
The foundation verifier matched 820 protected entries. BICK still reports
audit to core, audit to I/O, and district to core. Hosted checks are pending.

## RCOUNT audit package source

On GRAPH base 866d4a9, the audit verifier consumes the decoded package
and source verification through AuditPackageSource. The CLI and browser
still use the same package codec and source hashing through PackageDirectory.
Rust callers of the removed path and storage convenience functions can
compose PackageDirectory with verify_audit_package and use the existing
transcript writer separately.

Locked offline Rust 1.95.0 all-target validation passed 279 native tests
and 12 browser-adapter tests. All 820 foundation entries matched and the
original audit unit test module is byte-identical. BICK reports two
remaining edges, both to rcount-core. Hosted workbench replay is pending.

## RCOUNT ledger validation contract

Audit and district aggregation now consume ledger validation through the
contract. The CLI, browser and examples provide StandardLedgerValidator
from rcount-core. The existing core functions still own every validation
equation and preserve their public signatures. Rust callers of audit and
district aggregation now supply a validator.

Both native RCOUNT and the browser adapter passed BICK enforcement on this
stack. Locked offline Rust 1.95.0 all-target tests passed with 279 native
and 12 browser-adapter tests. All 820 foundation entries matched. The
original core and audit test modules remain byte-identical. Hosted
workbench replay is pending.
