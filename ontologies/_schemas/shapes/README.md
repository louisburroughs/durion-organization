# SHACL shapes

The SHACL shapes that check this repository's ontology. They are run by `scripts/validate_graphs.py`, `scripts/validate_catalog.py`, `scripts/validate_tools.py` and `scripts/validate_shapes.py`, and their seeded faults by the `scripts/seeded_*_checks.py` scripts.

| File | What it checks |
| --- | --- |
| `graph-checks.ttl` | The graph checks A1 to D17 over the RDF export |
| `graph-shapes.ttl` | The shapes S1 to S6 over the RDF export |
| `catalog-checks.ttl` | The catalog checks E1 to E9 over the catalogs' facts |
| `tool-checks.ttl` | The tool-design checks F1 to F22 over the tool designs' private facts |
| `contract-checks.ttl` | G1 and G2: a contract's "Related capabilities" table against the graph's typed edges |

The `.seeded.yaml` files hold the findings each seeded fault must give.

## No inference

**The shapes run on the asserted graph only.** pySHACL is called with `inference="none"`: no RDFS or OWL reasoning adds facts before the shapes run, so a shape sees only what the RDF export (or the private facts) states. A shape that needs a derived fact must find it in the data as written. If inference is ever turned on, every shape and every seeded fault must be checked again. (The Board, for Governance, 14 December 2026; the [runtime orchestration addendum](../../technical/domain-models/reviews/semantic-tooling-addendum-runtime-orchestration.md) found this was not written down.)

## What a run reports

Every check script ends with one of three results (`scripts/check_result.py`):

| Exit | Result |
| --- | --- |
| 0 | passed |
| 1 | findings |
| 2 | could not run (a crash, a time-out or a feature the validator does not support) |

Only a run that passed counts toward the "five clean runs" a new shape group needs before it becomes an error. A run with findings restarts the count. A run that could not run neither counts nor restarts it (The Board, for Governance, 14 December 2026).
