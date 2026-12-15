---
id: pt:catalog/capability/catalog-change-control
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/catalog-change-control]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - pt:catalog/contract/feature-implementation
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/06-quality.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
---

# Catalog change control

The team can update its catalog before the product's behaviour changes, and check the ontology with the validation tooling (graph description, meaning unchanged).

## Where it sits

Catalog stewardship & change control subdomain, Product Ontology domain, Product Team ("The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) The validation tooling comes from the Technical Team's Ontology quality & validation tooling (context-map row "ontology validation tooling", into the Product Team); the team runs it (guide 6). Behaviour changes are made afterwards in Product engineering (graph relation "changes to behavior, only after the catalog").

## Roles

- Accountable: Catalog steward (`pt:role/catalog-steward`).
- Contributing: Product engineer (`pt:role/product-engineer`), "behaviour changes held until the catalog update"; Contract and tool curator (`pt:role/contract-and-tool-curator`), "contract updates that follow the catalog change".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "AI prepares the catalog update and validation tooling checks it by rule; a role holder approves each change before behavior changes."

## Starts when

- A change of meaning has been approved and is to be recorded in the catalog (guide 3, Change control, step 3; `pt:journey/catalog-first-behavior-change`, stage 3).
- In `pt:journey/feature-delivery`, stage 2 ("Confirmation that the catalog and contracts are ready"): planned work has reached the team and the catalog must describe the behaviour it needs before it is built.

## Ends when

The catalog records the approved change, the ontology has been checked with the validation tooling, and the Catalog steward has approved the update; contracts, tests, code and tool metadata may then follow (guide 3, steps 4 and 5). In `pt:journey/feature-delivery`, the catalog describes the behaviour the planned work needs.

## Exceptions

Settled by a catalog rule:

- An ordinary implementation fix that changes no business meaning needs no catalog change ([catalog updated before behaviour changes](../policies/catalog-updated-before-behavior-changes.md), point 3).
- Planned work that needs behaviour the approved catalog and contracts do not describe is not built until the catalog is updated (`pt:catalog/contract/feature-implementation`, precondition 2 and its error `pt.not-ready.behaviour-not-in-approved-catalog`).
- The Catalog steward declines an update: it does not stand (graph mode reason).

Decided 7 December 2026 (steward survey):

- A change of meaning is approved under the team's agreed decision rights (Product Ontology 1).
- A fault the checks find is a finding weighed under those rights; it stops an update only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking (Product Ontology 10).
- Before a release, this subdomain gathers all findings into one pre-release report for Release planning (`pt:capability/release-planning-and-rollback`) and the team's release decision; a recurring support question the catalog does not answer is reported as a gap now, and missing support input as a separate gap (Product Ontology 11).
- When a change of behaviour is rolled back, the catalog reverts only if the meaning is withdrawn (Product Ontology 14).
- A Technical Team check the team adopts into its pipeline runs as one of Delivery pipeline operation's checks in DevOps, and this subdomain reads its ontology results (Product Development 8).

Decided 10 December 2026 (third open register, pt3-043.5):

- A change is a change of meaning when it alters the wording of an accepted catalog entry, the outcome of an accepted specification scenario, or a contract guarantee; anything else is an ordinary fix. A disputed case is settled by the team's consensus under its decision rights, and is treated as a change of meaning until then, so the catalog is updated first.

## Rules it depends on

- [The catalog is updated before the product's behaviour changes](../policies/catalog-updated-before-behavior-changes.md) (Product Team, draft).
- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): guide 3 says substantive changes need approval under the team's decision rights, reached by consensus.

## Used by

- `pt:journey/feature-delivery`, stage 2, "Confirmation that the catalog and contracts are ready" (with Contract definition and API documentation).
- Also, per the journey maps: `pt:journey/meaning-approval` (stage 3), `pt:journey/catalog-first-behavior-change` (stage 3), `pt:journey/scope-change-remodeling` (stage 6), `pt:journey/shared-asset-change-response` (stage 5), `pt:journey/guideline-change-adoption` (stage 5), the Management Team's `mgmt:journey/product-ontology-guideline-approval` (stage 5) and the Technical Team's `tech:journey/ontology-coaching-engagement` (stage 4), `tech:journey/ontology-quality-tool-release` (stage 5) and `tech:journey/ontology-quality-tool-fault` (stage 4). Written for the first; the others were read for its general behaviour only.

## Specification

[`../specifications/catalog-change-control.feature`](../specifications/catalog-change-control.feature)

## Contract

[`../contracts/catalog-change-control.md`](../contracts/catalog-change-control.md) (draft)

## Open questions

1. *Decided* (Product Ontology 1): under the team's decision rights.
2. *Decided* (Product Ontology 10): a finding, blocking only under an approved standard or an adopted check.
3. Where the line falls between a change of meaning and an ordinary implementation fix, and who decides it for a given piece of planned work. *Decided* (third open register, pt3-043.5, 10 December 2026): see Exceptions and contract guarantee 10; `pt.undecided.change-of-meaning-or-fix` retires with no replacement.
4. No context-map row carries planned work that needs uncatalogued behaviour from Product engineering or Project management to Catalog stewardship & change control (`pt:catalog/contract/feature-implementation`, open question 7), nor tells Product engineering that the catalog is ready.
5. Whether the team must use the Technical Team's validation tooling, or may check with its own (the Technical Team demonstrates rather than polices).
