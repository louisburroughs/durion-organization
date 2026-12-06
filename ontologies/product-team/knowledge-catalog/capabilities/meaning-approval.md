---
id: pt:catalog/capability/meaning-approval
status: draft
steward: TBD
version: 0.1.0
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
---

# Meaning approval

The team can approve the terms, policies, invariants, state models and specifications that become its product's authoritative meaning (graph description, meaning unchanged).

## Where it sits

Catalog stewardship & change control subdomain, Product Ontology domain, Product Team ("The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) It spans, per the graph, Domain modeling & context mapping ("source of the agreed model"; context-map row "agreed model") and Knowledge acquisition & practitioner research ("source of evidence"; context-map row "evidence": "Evidence becomes approved knowledge only through the catalog"). All three subdomains are in the Product Ontology domain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Catalog steward (`pt:role/catalog-steward`).
- Contributing: Domain modeler (`pt:role/domain-modeler`), "agreed model as the source of proposed meaning"; Practitioner researcher (`pt:role/practitioner-researcher`), "evidence behind each proposed entry".

Who gives the approval itself is not decided (open question 1).

## How it is done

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

Not settled (open questions):

- Who approves: the Catalog steward alone or the team by consensus (gap on stage 4 of `pt:journey/meaning-approval`; stage 4 of this journey).
- What agreement of the model is needed before meaning is approved, and who in the team gives it (gap on stage 15 of this journey).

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

1. **Who approves meaning:** the Catalog steward alone, or the team by consensus. The graph makes the Catalog steward accountable; guide 3 puts substantive changes under the team's decision rights, reached by consensus; the guidelines leave the approval step to each team (journey gaps on stage 4 of `pt:journey/meaning-approval` and stage 4 of this journey). The specification therefore names no approver.
2. **What agreement of the model comes first:** whether the team's consensus on the model (stage 15) is a condition of approving meaning (stage 16), and who in the team gives it (journey gap on stage 15). No context-map row carries the team's agreement from Consensus decisions & escalation to Catalog stewardship & change control.
3. Whether an application or configurable policy also needs a cited source or evidence before approval (guide 3 asks it only of external constraints and invariants).
4. Whether a proposal must have passed the consistency check before it can be approved, or the result is only put before the approver (`pt:journey/meaning-approval` orders the check at stage 3; this journey runs consistency checking at stage 17, after approval).
5. Whether approved entries need a recorded decision (a DDR, guidelines rule 12, *Proposed*) for material behavioural choices.
