---
id: pt:catalog/capability/meaning-approval
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/meaning-approval]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/catalog-version-history
  - guidelines/product-ontology/03-knowledge-authority.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
---

# Meaning approval

The team can approve the terms, policies, invariants, state models and specifications that become its product's authoritative meaning (graph description, meaning unchanged).

## Where it sits

Catalog stewardship & change control subdomain, Product Ontology domain, Product Team ("The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) It spans, per the graph, Domain modeling & context mapping ("source of the agreed model"; context-map row "agreed model") and Knowledge acquisition & practitioner research ("source of evidence"; context-map row "evidence": "Evidence becomes approved knowledge only through the catalog"). All three subdomains are in the Product Ontology domain.

## Roles

- Accountable: Catalog steward (`pt:role/catalog-steward`).
- Contributing: Domain modeler (`pt:role/domain-modeler`), "agreed model as the source of proposed meaning"; Practitioner researcher (`pt:role/practitioner-researcher`), "evidence behind each proposed entry".

Who gives the approval was decided on 7 December 2026 (steward survey, Product Ontology 1): the team agrees its decision rights once, by consensus, in Ontology bundle setup (`pt:capability/ontology-bundle-setup`); the first model needs the team's consensus; ordinary entries are approved here under those rights. Which role the rights name for ordinary entries is the team's own choice and is not recorded here.

Decided 10 December 2026 (third open register, R-44, pt3-084): the Catalog steward brings a rule's meaning to approval and records it; the approval itself is the team's, by consensus or under the decision rights it set. The Domain modeler and the Practitioner researcher contribute. No new role is added. The approver is recorded in Catalog version history as "the team" with the decision record id, or as a role id, never as a person (R-39).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Approval of authoritative meaning is the accountable human decision; AI supports it with consistency checks and evidence summaries but cannot give it."

## Starts when

- In `pt:journey/existing-product-ontology-build`, stage 16 ("Approval of first meaning"), after the team's agreement of the model (stage 15).
- In `pt:journey/meaning-approval`, stage 4, when a member, a domain agent or practitioner evidence has proposed a new term or rule, it has been placed in the domain model and checked for consistency.

## Ends when

Each proposed entry has been approved, and so is part of the approved catalog, or declined, and so is not. Recording the version is Catalog version history (`pt:capability/catalog-version-history`, same stage) and publishing is Approved knowledge publishing; neither is done here.

## Exceptions

Settled by a source:

- AI does not give the approval (graph mode reason; guide 3, "AI must not make consequential decisions on its own", *Established*).
- An external constraint or invariant with no cited source is not approved, and an external constraint must also record the jurisdiction it applies in (guide 3, "Four kinds of rule", *Established*).
- A declined entry is not part of the approved catalog; earlier approved meaning is unchanged.
- Evidence and proposals are not approved meaning until approved ([evidence becomes knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)).
- The first model of the product is approved only by the team's consensus; an ordinary entry is approved under the decision rights the team agreed in Ontology bundle setup; with no agreed decision rights, no ordinary entry is approved (steward survey, Product Ontology 1).

Not settled (open questions):

- Where the line between an ordinary entry and a substantive change falls beyond the three the decision names (first model, context map, agent tool exposures); the team's decision rights set it.

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): where the team itself approves, it does so by consensus (guide 3, "Substantive changes need approval under the team's agreed decision rights, which are reached by consensus, never by voting").
- Guidelines rules 2, 5 and 6 (*Established*) and guide 3, "Four kinds of rule" and "Human semantic stewardship" (*Established*). No catalog entry restates them.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build` | 16, Approval of first meaning (written for this one) |
| `pt:journey/initial-ontology-establishment` | 14, Approval of first meaning |
| `pt:journey/meaning-approval` | 4, Approval of meaning (read for its general behaviour) |

Also, per the graph, `pt:journey/catalog-first-behavior-change`, `pt:journey/catalog-error-correction`, and the Technical Team's `tech:journey/domain-agent-method-release` and `tech:journey/shared-model-reuse`. Not read for this entry beyond their names.

## Specification

[`../specifications/meaning-approval.feature`](../specifications/meaning-approval.feature)

## Contract

[`../contracts/meaning-approval.md`](../contracts/meaning-approval.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey, Product Ontology 1):* the team agrees its decision rights once by consensus in Ontology bundle setup; the first model, the context map and agent tool exposures need team consensus; ordinary entries are approved in this subdomain under those rights. The specification names no role, since the rights are the team's.
2. *Decided for the first model (Product Ontology 1):* the team's consensus on the model (stage 15) is a condition of approving first meaning (stage 16). Still open: no context-map row carries the team's agreement from Consensus decisions & escalation to Catalog stewardship & change control.
3. Whether an application or configurable policy also needs a cited source or evidence before approval (guide 3 asks it only of external constraints and invariants).
4. Whether a proposal must have passed the consistency check before it can be approved, or the result is only put before the approver (`pt:journey/meaning-approval` orders the check at stage 3; this journey runs consistency checking at stage 17, after approval).
5. Whether approved entries need a recorded decision (a DDR, guidelines rule 12, *Proposed*) for material behavioural choices.
