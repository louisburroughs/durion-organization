---
id: tech:domain-model/review/runtime-orchestration-round-2-tech-delivery-practices-tooling
status: draft
owner: Technical Team (Delivery Practices & Tooling)
version: 0.1.0
---

# Round 2: Delivery Practices & Tooling

Everything below is a **Proposal**. Guideline wording stays *Proposed* until Standards approves it.

## 1. The other members' answers, restated

| Member | Wants ... to protect ... within ... | Worst outcome it prevents |
| --- | --- | --- |
| Knowledge Engineering | wants a runtime that reads, never writes, the ontology, with one authored source, derived facts apart and permanent IRIs, to protect meaning in the catalog and graph, within rule 25 and the 11 December decisions | a projection, a derived fact or a model's score becoming truth by the back door; a crash read as a clean run |
| AI & Agent Engineering | wants one guide 5 section, "Choosing tools at run time", to protect safe, provider-independent tool choice, within the Established rule that authorization is checked when a tool runs and the Management mode values | a confidence score raising a capability above its mode |
| Architecture & Standards | wants the design offered as a reference architecture with choices recorded in an ADR, plus a rule 26, to protect Product Teams' freedom and provider swaps, within Standards' sole approval and tooling being optional | a guideline that ties every product to one provider or to Jev |
| Data Management & Security (input) | wants the guidelines to point to Business Support's policies, to protect customer and personal data, within the binding security and privacy policies | personal data leaving the Product Team or kept beyond the retention schedule |

## 2. Can I live with them?

- **Knowledge Engineering:** yes. Its exit codes now match mine (below).
- **AI & Agent Engineering:** yes. Provider and model points are outside my domain; I stand aside.
- **Architecture & Standards:** yes, provided the reference architecture keeps the publication guarantees (validated revision, last good kept on failure) as part of it.
- **Data Management & Security:** yes; see section 4.

No objections.

## 3. The five differences

1. **Exit codes.** 0 passed, 1 findings, 2 could not run (crash, parse error, unsupported feature, timeout). No code 3. A CI step time-out is reported as "could not run". "Five clean runs" counts exit 0 only. The exit code follows the severity our scripts treat as an error, not `sh:conforms`, which turns false on any warning.
2. **Guide 5.** Outside my domain for the content; I stand aside on the tool-choice items. I can live with one section, "Choosing tools at run time": Architecture & Standards' opening (a reference architecture a Product Team may adopt, choices in an ADR and a build-or-buy record), then AI & Agent Engineering's ten items. My "Publish the ontology as a revision" stays a separate section, since it holds for any runtime reader, not only tool choice. Rule 26 in Architecture & Standards' words is acceptable to me if it adds: "...generated, read-only views, published as a validated revision..."; no rule 26 is also acceptable.
3. **Operation and permission nodes:** generated from `OpenAPI.yaml` and `permissions.yaml` into a separate named graph, rebuilt in every publication and released in the same revision as the rest. This repository's private tool facts stay as they are.
4. **n10s or a second validator:** one reference validator gives the result of record and the gate. A second may run as an extra check, reported separately with parity tests, never a gate. This joins Knowledge Engineering's wording with "advise against" as the gate.
5. **Decision Definition:** outside my domain (Knowledge Engineering, AI & Agent Engineering). Pipeline condition only: each definition is versioned, validated and released inside the published revision.

## 4. Data Management & Security's conditions

- Graph store: a projection inside the Product Team's environment; queries run with the caller's access and tenant scope. Met.
- Permission nodes: name permissions only, never who holds them. Met, since they come from `permissions.yaml`.
- IRIs: never contain personal data. Added to the IRI check (guide 5 CI controls).
- Telemetry: kept under Business Support's retention schedule and legal holds; per-product choices only inside that. Met.

## 5. Position change

- **previous:** 1 findings, 2 crash, 3 timeout (round-1 script proposal; the guideline text already said 0, 1, 2).
- **updated:** 0 passed, 1 findings, 2 could not run, with timeouts and unsupported features in 2.
- **new_evidence:** pySHACL's command line uses 3 for "a SHACL feature it has not implemented" (research note, finding 23), so a 3 for timeout would clash; SHACL sets `sh:conforms` false on any warning (finding 3).
- **constraint_check:** (1) generated artifacts untouched: unaffected; (2) one authored source, RDF generated: unaffected; (3) Product Teams run their pipelines: the convention is a guideline, not a gate run by us; (4) telemetry under Business Support's policies: unaffected.
