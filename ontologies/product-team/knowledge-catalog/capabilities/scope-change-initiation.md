---
id: pt:catalog/capability/scope-change-initiation
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/scope-change-initiation]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
---

# Scope change initiation

Recognising when an improvement changes the product's scope and starting that change with the domain model (graph description). In the journey "Changing the product's scope" it is stage 1, "Recognition of a scope change".

## Where it sits

Subdomain **Product roadmap & improvement**, in the Product Team's **Product Evolution** domain (`pt:subdomain/product-roadmap-improvement`). The domain map gives the subdomain "Improving the product within its existing scope, informed by strategy, feedback and analysis"; a change that goes beyond that scope is what this capability recognises.

The graph relates the capability to one other subdomain:

- **Domain modeling & context mapping** (Product Team, Product Ontology): "destination of scope changes to model". Context-map row "Product roadmap & improvement | Domain modeling & context mapping | scope changes | A change of scope starts with the model"; between domains, "Product Evolution → Product Ontology | Customer–supplier | Scope changes and new proposals start with the model". The cross-domain contract for that row is written with this entry ([`product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes`](../contracts/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes.md)).

The capability compares an improvement with the domain model (graph mode reason). The domain model is kept in Product Ontology; no context-map row carries it, or the Domain modeler's view of it, to Product roadmap & improvement (open question 3).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Roadmap steward (`pt:role/roadmap-steward`). Confirms a flagged scope change before the change starts (graph mode reason: "a role holder confirms before the change starts"; that the Roadmap steward is that role holder follows from `owned_by` and is *Proposed*, open question 2).
- **Contributing:** Domain modeler (`pt:role/domain-modeler`): "Modelling input on whether an improvement changes the product's domain boundaries" (graph).
- **In "Changing the product's scope", stage 1:** Roadmap steward. **In "Remodeling the domain for a change of scope", stage 1 ("Receipt of the scope change"):** Roadmap steward and Domain modeler.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-led, human-approved.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can compare an improvement with the domain model and flag a scope change; a role holder confirms before the change starts."

*Proposed* (shape only): the work is described in three steps: a **flagged scope change** (the AI's or a person's finding that a candidate improvement or need changes what the product covers, with the comparison behind it), the **confirmed scope change** (the flag once the Roadmap steward has confirmed it), and the **hand-over** of the confirmed scope change to Domain modeling & context mapping.

## Starts when

- A roadmap item or customer need is found to change what the product covers (trigger of `pt:journey/product-scope-change`).
- In particular: an improvement known to go beyond the product's existing scope is put forward for the roadmap's order and is declined there (`pt:catalog/contract/roadmap-prioritization`, error `pt.declined.improvement-outside-existing-scope`, "Take it up as a scope change"); or a stated need reaches the roadmap over the row "feedback & needs" (`pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`).
- Catalog stewardship & change control finds, in a catalog correction or a rule correctness review, that a business rule needs remodeling: the rule goes in here as a scope change (decisions from the steward survey, Product Ontology 13).

## Ends when

- The Roadmap steward has confirmed the scope change and it has been handed to Domain modeling & context mapping, where modelling starts (context map, "A change of scope starts with the model"; trigger of `pt:journey/scope-change-remodeling`, "Product roadmap & improvement initiates a scope change").
- Or the Roadmap steward has declined the flag: no scope change starts and nothing is handed on. What then becomes of the candidate improvement is Open (open question 4).

## Exceptions

- **The flag is not confirmed.** Nothing starts and nothing is handed to modelling (mode reason).
- **It cannot be said whether the change is inside or outside the existing scope.** How the scope is stated is not recorded (glossary, "Existing product scope"); the existing code `pt.undecided.new-product-scope-boundary` stops the work and raises the open question (open question 1).
- **No domain model exists to compare with.** The comparison cannot be made (`pt.not-found.domain-model-not-found`, existing code).
- **The change may amount to replacing the product mandate.** Not decided here. Replacing the mandate with an entirely new product is reserved outside the Product Team ([policy](../../../management/knowledge-catalog/policies/venture-authorization-reserved-to-the-management-team.md), point 3); the check against the mandate is stage 3 of the journey, and where the line falls is a recorded gap.

## Rules it depends on

- [Authorizing a new venture is reserved to the Management Team](../../../management/knowledge-catalog/policies/venture-authorization-reserved-to-the-management-team.md) (`mgmt`, application-policy), point 3: a team does not replace its own mandate. Starting a scope change decides nothing about the mandate.
- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): the team's decision on the scope change is taken by consensus (journey stage 5), not by confirming a flag here.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "Improving the product within its existing scope" (domain map, Product roadmap & improvement); "A team may improve its ontology within the scope of the existing product" (operating model, "Product evolution and succession", a working draft).
- "A change of scope starts with the model" (context map, row "scope changes").

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-scope-change`, Changing the product's scope | 1, Recognition of a scope change |
| `pt:journey/scope-change-remodeling`, Remodeling the domain for a change of scope | 1, Receipt of the scope change |

This draft was written for the first row; the second was read for its trigger and roles.

## Specification

[`../specifications/scope-change-initiation.feature`](../specifications/scope-change-initiation.feature)

## Contract

[`../contracts/scope-change-initiation.md`](../contracts/scope-change-initiation.md) (draft)

## Open questions

1. **Where the existing product scope ends, and how it is stated.** Not recorded (glossary, "Existing product scope" and "Improvement"). Without it, a flag cannot be checked. Parked in the Product Team domain map.
2. *Settled (decisions from the steward survey, Product Evolution 1):* the Roadmap steward's confirmation is enough to start a scope change; the team's consensus is needed to agree it, at stage 5 of the journey. A confirmed scope change may be traced for its impact to inform that decision; its version of meaning is recorded at approval and is in force from release (Product Evolution 16).
3. **No context-map row carries the domain model, or the Domain modeler's input, from Domain modeling & context mapping to Product roadmap & improvement**, though the comparison needs it. Needs agreement from `pt-product-ontology`.
4. **What becomes of a candidate improvement whose flag is declined**: whether it returns to Roadmap prioritization as an improvement. Not recorded.
5. **Whether a scope change can be withdrawn once handed to modelling**, and by whom. Not recorded.
6. **Whether a stated need behind a scope change can identify a customer or a person.** Not recorded; this entry assumes it is stated by kind (*Proposed*), not reviewed by Data Management & Security.
7. **The role "Roadmap steward" is a candidate.** Who holds it is a role question, parked in the Management domain map's open questions.
