---
id: mgmt:catalog/contract/product-ontology-guideline-approval
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/product-ontology-guideline-approval
graph_nodes: [mgmt:capability/product-ontology-guideline-approval]
sources:
  - mgmt:catalog/capability/product-ontology-guideline-approval
  - mgmt:catalog/specification/product-ontology-guideline-approval
  - mgmt:catalog/contract/standards-publication-and-versioning
  - mgmt:catalog/contract/organization-ontology-stewardship
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - guidelines/product-ontology/README.md
  - CLAUDE.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 18)
---

# Product-ontology guideline approval: capability contract

Promises the Technical Team, Governance and every Product Team that a product-ontology guideline becomes a standard every product ontology follows only on the Management Team's consensus decision in Standards, with the CTO's agreement, after a review against the existing guidelines and recorded decisions and a check against security policies and obligations (decisions-steward-survey.md, Shared Operations 1 and 2); that a guideline not approved stays Proposed, with the reasons; and that an approval passes to publication.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The proposed guideline | A new product-ontology guideline, or a change to one, as the Technical Team proposes it | Technical Team: drafted in Knowledge Engineering (`tech:capability/product-ontology-guideline-drafting`) and submitted by Technical standards (Architecture & Standards 4), over the row "proposed ⇄ approved standards" | no | always |
| The existing guidelines and recorded decisions | The guidelines with their Established or Proposed tags, and the Decisions from review the proposal must fit | Governance (this repository) | no | always |
| *Proposed.* The result of the consistency checks | Whether the ontology checks pass on the proposal (`tech:capability/ontology-consistency-checking`, journey stage 2) | Technical Team, Knowledge Engineering | no | Open: whether it is required (open question 5) |
| The CTO's agreement | That the CTO agrees with the decision | `mgmt:role/chief-technology-officer` | no | always, for an approval (Shared Operations 1) |
| The published security policies and obligations | What the proposal is checked against before the decision | Security policy & risk (Business Support) and Compliance; no context-map row yet carries the security policies to Standards | no | always (Shared Operations 2) |
| Product Teams' views | What the Product Teams' ontology stewards say about the proposal, as the Technical Team's proposal records it | Technical Team, in the proposal (Shared Operations 2) | no | when the proposal records any |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The review findings | Where the proposed guideline agrees or conflicts with the existing guidelines and recorded decisions | `mgmt:role/standards-steward` | no |
| The guideline decision | Approved as a standard, or not approved, with the reasons | Standards (publication, `mgmt:capability/standards-publication-and-versioning`); the Technical Team, on the row "proposed ⇄ approved standards" (Architecture & Standards 4); *Proposed:* Governance, for recording (open question 2) | no |
| The approved guideline | The guideline as approved, for publication as an approved standard | Standards (publication) | no |

## Preconditions

1. The Technical Team has proposed the guideline, new or changed (graph description; domain map, Standards row; README, Who decides; scenario "Standards approves a guideline the Technical Team proposed", Given).
2. The proposal has been reviewed against the existing guidelines and recorded decisions (graph mode reason; same scenario, Given).
3. The proposal has been checked against Business Support's security policies and Compliance's obligations (Shared Operations 2; scenario "No decision before the check against security policies and obligations").
4. For an approval: the Management Team has reached consensus and the CTO has agreed (Shared Operations 1; scenario "Without the CTO's agreement no guideline is approved").

## Guarantees

1. A guideline is approved as a standard only on the Management Team's consensus decision in Standards, with the CTO's agreement; a review, by an AI agent or anyone else, is not an approval and binds no product ontology ("A review of a proposed guideline is not an approval"; "Without the CTO's agreement no guideline is approved"; graph mode reason; Shared Operations 1).
2. An approved guideline passes to publication as an approved standard that every product ontology follows ("Standards approves a guideline the Technical Team proposed"; domain map, "Only approved standards bind teams"; README, "Only approved rules are binding").
3. A guideline Standards does not approve stays Proposed, and the reasons go back to the Technical Team ("Standards does not approve a proposed guideline"; journey outcome, candidate).
4. An approved guideline is not marked Established until the decision is recorded in a Decisions from review table ("An approved guideline is marked Established only once the decision is recorded"; `CLAUDE.md`, Product ontology guidelines).
5. The decision changes no guideline's wording: the Technical Team owns the methods and proposes changes to them (README, Who decides; entry, Where it sits).
6. Standards records each decision with its reasons (Shared Operations 1).
7. Product Teams are heard through the comments the Technical Team's proposal records; Standards runs no consultation of its own ("Product Teams are heard through the Technical Team's proposal"; Shared Operations 2). The Product Teams' stewards are heard before the change goes to Standards (Product Ontology 18), so a proposal that reaches Standards already carries their comments.
8. A proposal reaches Standards only through Technical standards, which submits it; a guideline proposal sent from Knowledge Engineering directly is not taken up (Architecture & Standards 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A decision is asked for on a guideline the Technical Team has not proposed, or a proposal is asked for that Standards has not received | `mgmt.not-found.guideline-proposal-not-found` (new) | Nothing is decided | Checks which proposal is meant; the Technical Team proposes it |
| A decision is asked for before the proposal has been reviewed | `mgmt.not-ready.guideline-review-not-done` (new) | Nothing is decided (precondition 2) | Has the proposal reviewed, then asks again |
| A decision is asked for before the check against security policies and obligations | `mgmt.not-ready.standard-check-not-made` | Nothing is decided (precondition 3) | Has the check made, then asks again |
| An approval is asked for without the CTO's agreement | `mgmt.not-ready.cto-agreement-not-given` | The guideline stays Proposed (guarantee 1) | Takes the proposal to the CTO |
| The Management Team does not approve the proposed guideline | `mgmt.declined.guideline-kept-proposed` (new) | The guideline stays Proposed; the reasons are given (guarantee 3) | The Technical Team redrafts from the reasons, or leaves it Proposed |
| An approved guideline is to be marked Established and the decision is not recorded, or a guideline Standards has not approved is to be marked Established | `mgmt.not-ready.guideline-not-approved-in-standards` (existing) | The guideline stays Proposed (guarantee 4) | Takes the guideline to Standards, or has the decision recorded |
| *Proposed.* The decision is to be passed to Governance for recording and no link carries it | `mgmt.undecided.guideline-decision-recording-handoff` (new) | The decision is not treated as recorded | Stops and raises the open question (open question 2) |
| *Proposed.* A proposal arrives from Knowledge Engineering directly, not through Technical standards | `mgmt.undecided.guideline-proposal-route` (to be reworded or retired: the route is decided, Architecture & Standards 4) | Nothing is decided on it (guarantee 8) | Sends it through Technical standards |

## Rules enforced

No catalog rule yet. From the Management domain map, Standards row ("Only approved standards bind teams") and the guidelines' README ("Only approved rules are binding"): guarantees 1 and 2. From `CLAUDE.md` (repository guidance; never upgrade a Proposed rule to Established without a recorded decision): guarantee 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Product-ontology guideline approval | requires | Product-ontology guideline drafting (`tech:capability/product-ontology-guideline-drafting`) | Precondition 1 holds only because drafting produced the proposal (journey stages 1 and 2) |
| Product-ontology guideline approval | parallel_with | Ontology consistency checking (`tech:capability/ontology-consistency-checking`) | Both used in journey stage 2; whether the checks must pass first is open (open question 5) |
| Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`) | requires | Product-ontology guideline approval | Its precondition 1: Standards has approved the standard (`mgmt:catalog/contract/standards-publication-and-versioning`) |
| Organization ontology stewardship (`mgmt:capability/organization-ontology-stewardship`) | requires | Product-ontology guideline approval | Its precondition 4: a guideline is marked Established only once approved in Standards (`mgmt:catalog/contract/organization-ontology-stewardship`) |

## Links

- Capability entry: [`../capabilities/product-ontology-guideline-approval.md`](../capabilities/product-ontology-guideline-approval.md)
- Specification: [`../specifications/product-ontology-guideline-approval.feature`](../specifications/product-ontology-guideline-approval.feature)
- Rules: none in the catalog yet.
- Decisions: Management domain map, Decisions from review, "Does Standards belong with governance or shared services?"; Responsibilities confirmed in review, "Approving technical standards proposed by the Technical Team | Standards".
- Cross-domain contracts: the Technical row "proposed ⇄ approved standards" has a contract ([`technical-standards-to-standards-proposed-and-approved-standards`](../../../technical/knowledge-catalog/contracts/technical-standards-to-standards-proposed-and-approved-standards.md)) from Technical standards, which now submits guideline proposals too (Architecture & Standards 4).

## Open questions

1. Decided (Shared Operations 2; Product Ontology 18): Product Teams' stewards are heard before the change goes to Standards, through the Technical Team's proposal.
2. How the decision reaches a Decisions from review table, and which (entry, open question 2).
3. Decided (Architecture & Standards 4): the proposal comes through Technical standards, and the decision goes back on the same row. The decision text also says Standards decides it "in its one approval capability" (Technical standards approval); this capability still holds its own approval, as its graph mode requires. Whether it becomes a review step like AI agent standards approval is a graph change for the steward.
4. Whether rules already tagged Established count as approved, and how a guideline not proposed by the Technical Team is decided (entry, open questions 4 and 5).
5. Whether consistency checks must pass before Standards decides (entry, open question 7). The CTO's agreement is required (Shared Operations 1).
