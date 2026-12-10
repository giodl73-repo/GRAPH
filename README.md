# GRAPH

What changes when you block one connection in a network? How can someone else
inspect the district plan you drew, or replay a check on an election-count
package? GRAPH brings those questions together in three reusable Rust projects.

<a href="https://giodl73-repo.github.io/GRAPH/rline/"><img src="docs/images/rline-blocked-edge.png" alt="RLINE graph with a dashed blocked connection between South and West, and North selected as the starting node" width="780"></a>

*The RLINE blocked-edge example shows how West becomes unreachable from North.
Select the image to run the example yourself.*

## Try a graph, a district plan, or an audit

Open [RLINE](https://giodl73-repo.github.io/GRAPH/rline/), pick **Blocked edge**,
and inspect the graph. Change the source node and compare the distances and
connectivity. You can download the exact input and report to replay the example.

Open [RPLAN](https://giodl73-repo.github.io/GRAPH/rplan/) to inspect a
district-plan package and its recorded evidence. Open
[RCOUNT](https://giodl73-repo.github.io/GRAPH/rcount/) to verify a synthetic
election-count package, trace reconciliation findings, or replay a supported
audit example. The [project catalog](projects/README.md) links each workbench
to its source and build instructions.

[Project integration](PROJECT_INTEGRATION.md) · [Review roles](.roles/ROLE.md) · [License and source rights](LICENSE.md)

## Licensing

Destination-owned software is MIT. Original destination content uses CC BY-NC 4.0. Imported projects and data retain their own terms. See the [scoped license notice](LICENSE.md).
