---
id: mgmt:catalog/capability/product-ontology-guideline-approval
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/product-ontology-guideline-approval]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Standards; Responsibilities confirmed in review, "Approving technical standards proposed by the Technical Team")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - CLAUDE.md
  - mgmt:catalog/capability/standards-publication-and-versioning
  - mgmt:catalog/capability/organization-ontology-stewardship
  - tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 18)
---

# Product-ontology guideline approval

Approves the product-ontology guidelines the Technical Team proposes as standards every product ontology follows. (Graph description, meaning unchanged.)

## Where it sits

Standards subdomain, Shared Operations domain, Management Team (Management domain map, Standards row: "Approving the technical standards the Technical Team proposes ... Only approved standards bind teams"). The product-ontology guidelines say the same of themselves: "Management Team (Standards): Approves these guidelines. Only approved rules are binding" (`guidelines/product-ontology/README.md`, Who this is for, and who decides). A subdomain says where the responsibility lives; it does not act.

What does not sit here:

- Drafting a guideline and owning its methods: the Technical Team, Knowledge Engineering (`tech:capability/product-ontology-guideline-drafting`; README: the Technical Team "owns the methods and tooling in these guidelines and proposes changes to them").
- Publishing an approved guideline and keeping its versions: [Standards publication and versioning](standards-publication-and-versioning.md), in the same subdomain.
- Recording the decision in a "Decisions from review" table and marking the rule Established in the repository: Governance, which keeps this repository ([Organization ontology stewardship](organization-ontology-stewardship.md)). How the decision passes from Standards to Governance is not modelled (journey gap, stage 3; open question 2).
- A team's request for an exception to an approved guideline: Standards exception handling (`mgmt:capability/standards-exception-and-non-conformance-handling`), after the Technical Team's advice (domain map, Standards row).
- A product's own ontology: its Product Team (README; Product Team domain map, Product Ontology).

The graph relates it to the Technical Team's Knowledge Engineering domain ("proposal of the guidelines and methods") and to the Product Team's Product Ontology domain ("adherence to the approved guidelines").

## Roles

- Accountable: Standards steward (`mgmt:role/standards-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`), "technical judgement on the proposed guidelines".
- In the journey *Approving a product-ontology guideline*: the Technical Team's Ontology quality toolsmith at the review (stage 2), and the Governance rules steward at the recording (stage 3).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can review proposed guidelines against existing rules and decisions; a role holder approves because they bind every product ontology.

Decided (decisions-steward-survey.md, Shared Operations 1 and 2): a guideline, like every standard, is decided in Standards by Management Team consensus with the CTO's agreement, and Standards records the decision with its reasons. Before the decision the proposal is checked against Business Support's security policies and Compliance's obligations; Product Teams are heard through the Technical Team's proposal, which records their comments, and Standards runs no consultation of its own.

## Starts when

The Technical Team proposes a new or changed product-ontology guideline (journey trigger, `mgmt:journey/product-ontology-guideline-approval`). In `tech:journey/product-ontology-guideline-revision` (stage 4, "Submission for approval as a standard") the proposal is submitted to Standards. Decided: Knowledge Engineering drafts it and Technical standards submits it (Technical decisions, Architecture & Standards 4), after the Product Teams' stewards have been heard (Product Team decisions, Product Ontology 18).

## Ends when

The guideline is approved as a standard and passes to publication, or it stays Proposed with the reasons (journey outcome, candidate). It is marked Established in `guidelines/product-ontology` only once the decision is recorded (`CLAUDE.md`: "never upgrade a proposed rule to established without a recorded decision"); the marking itself sits in Governance.

## Exceptions

Settled by the repository's own rules (repository guidance, not catalog rules):

- An AI review of a proposed guideline is not an approval: a role holder decides (graph mode reason).
- A guideline Standards has approved is not marked Established until the decision is recorded (`CLAUDE.md`, Product ontology guidelines).
- Without the Management Team's consensus and the CTO's agreement, no guideline is approved (Shared Operations 1).
- No guideline is decided before the check against Business Support's security policies and Compliance's obligations (Shared Operations 2).
- The Product Teams' ontology stewards are heard through the comments the Technical Team's proposal records, before the change goes to Standards; Standards does not hold a hearing of its own (Shared Operations 2; Product Ontology 18).
- A guideline proposal reaches Standards only through Technical standards (Architecture & Standards 4).

Not settled; each is an open question:

- A guideline that did not start as a Technical Team proposal, for example rules 16 to 24, which `CLAUDE.md` says come from this repository's decisions rather than the operating model.
- A proposal to retire a guideline.

## Rules it depends on

No catalog policy or invariant states these rules yet; they are in the domain map, the guidelines and the repository guidance:

- "Only approved standards bind teams" (Management domain map, Standards row); "Only approved rules are binding" (`guidelines/product-ontology/README.md`).
- Established and Proposed: a Proposed rule is "recommended practice that still needs ratification" (README, How to read the rules); it is not upgraded to Established without a recorded decision (`CLAUDE.md`).
- The only constraints a team must accept as they are include Management-approved standards (`CLAUDE.md`, Context-map design rules; Technical and Product Team context maps).

## Used by

- `mgmt:journey/product-ontology-guideline-approval`, stage 2 ("Review against product ontology practice") and stage 3 ("Approval decision and recording"). Written for this journey.
- Also, per the graphs: `mgmt:journey/organization-ontology-change`, stage 3 ("Decision on the change"; gap: guideline changes go through Standards after the Technical Team proposes them); `tech:journey/product-ontology-guideline-revision`, stage 4.

## Specification

[`../specifications/product-ontology-guideline-approval.feature`](../specifications/product-ontology-guideline-approval.feature)

## Contract

[`../contracts/product-ontology-guideline-approval.md`](../contracts/product-ontology-guideline-approval.md) (draft). No cross-domain contract: no context-map row carries a product-ontology guideline between Knowledge Engineering and Standards (open question 3).

## Open questions

1. **How the Product Teams' ontology stewards are heard.** Decided (Shared Operations 2): through the Technical Team's proposal, which records their comments; no separate consultation.
2. How a guideline decision in Standards reaches a "Decisions from review" table, and which table (journey gap, stage 3; `mgmt:catalog/capability/organization-ontology-stewardship`, open question 6). The only internal row between the two domains is "Governance | Standards | Approval of standards", which runs from Governance to Standards.
3. Decided (Architecture & Standards 4): through Technical standards on the row "proposed ⇄ approved standards" (Technical context map). The decision also says Standards decides such proposals "in its one approval capability" (Technical standards approval); whether this capability then becomes a review step, as AI agent and backup and recovery approvals did, is a graph change (mode and edges) for the steward.
4. Whether the rules already tagged Established (1 to 10 and 15) count as approved by Standards; no approval of them is recorded. The survey option confirmed as Shared Operations 1 says that under it Established guideline rules bind only after one Standards decision; that decision has not been taken.
5. Whether a guideline proposed from a repository decision rather than by the Technical Team (rules 16 to 24) needs a Technical Team proposal before Standards decides.
6. **Who decides.** Decided (Shared Operations 1): Management Team consensus with the CTO's agreement. Which role records a consensus decision is a role question (park in the Management domain map's open questions).
7. Whether consistency checks (`tech:capability/ontology-consistency-checking`, stage 2) must pass before Standards decides. The check that is required is against security policies and obligations (Shared Operations 2); the consistency checks are not named in the decision.
8. **How Standards reviews a proposal.** Decided (Shared Operations 2): no consultation of its own; check against security policies and obligations required. By when it decides is not set.
