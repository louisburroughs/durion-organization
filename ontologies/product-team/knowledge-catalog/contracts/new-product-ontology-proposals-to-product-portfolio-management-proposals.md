---
id: pt:catalog/contract/new-product-ontology-proposals-to-product-portfolio-management-proposals
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/new-product-ontology-proposals
  to: mgmt:subdomain/product-portfolio-management
  carries: proposals ⇄ venture, succession & failure decisions
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/new-product-ontology-proposals, mgmt:subdomain/product-portfolio-management]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, pt:catalog/capability/new-venture-proposal, pt:catalog/specification/new-venture-proposal, pt:catalog/invariant/consensus-not-voting, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-36; C-08)]
---

# New product & ontology proposals to Product portfolio management, proposals: cross-domain contract

Promises Product portfolio management that a venture proposal a Product Team sends is one the team agreed by consensus to make; and promises the team that the decision on its proposal comes back to it. This contract covers the proposal and the venture decision only (open question 2).

## Context-map link realized

- Product Team context map, Management Team: "New product & ontology proposals | proposals ⇄ venture, succession & failure decisions | Two-way" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, Product Teams: "Product Teams | Product portfolio management | Proposals for new products or ontologies; decisions on new ventures, succession and failure | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses differently. The front matter copies the Product Team's row; neither wording is chosen over the other (open question 1). The Product Team context map also gives the pattern between the Management Team and Product Evolution: "Reserved decisions: Ventures, succession and failure are decided by the Management Team."

## Owner

New product & ontology proposals (Product Team, Product Evolution) owns the meaning of what it exposes: the venture proposal. The meaning of what comes back, the venture decision, is owned by Product portfolio management (Management Team, Strategy & Governance), which decides. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The venture proposal | A proposal for a new ontology or application, carrying the opportunity assessment, the proposed ontology and the business model outline | no (*Proposed:* it names no person) | When the team has agreed by consensus to propose (`pt:catalog/contract/new-venture-proposal`, preconditions 1 and 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The venture decision | Authorized, or declined with reasons (outcome of `mgmt:journey/new-venture-to-running-team`) | no | To end the proposal. Open: by when (open question 3) |
| The venture's incubation criteria, with an authorization | The envelope, time box and milestones Product portfolio management sets for the venture when it authorizes it, within the portfolio envelope Capital planning sets; the standing default review applies unless the authorization says otherwise (fourth open register P-36 and C-08, The Board, 11 December 2026; draft) | no | With an authorizing venture decision |

## Permitted interactions

This is an **agreed message** out and a **reserved decision** back. The decision is not a routine approval gate on the team's own work: it is one of the decisions the domain map reserves outside the team ("The Management Team decides whether to authorize a new venture"; reserved column, "Replace the product mandate with an entirely new product").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| New product & ontology proposals (Product Team) | Send a venture proposal the team agreed by consensus to make; hold the decision that comes back | Send a proposal the team has not agreed; start the venture or replace its product mandate on a proposal |
| Product portfolio management (Management Team) | Decide whether to authorize the venture, and return the decision, a decline with its reasons | Open: whether it may change the proposal, or ask for it to be changed (open question 4) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Venture proposal | Product Team | Proposed term; not yet in a glossary |
| Venture decision | Management Team | Proposed term; not yet in a glossary. Owned by Product portfolio management |
| New venture | Management Team | Proposed term; not yet in a glossary. The maps use "venture" and "new venture" without defining them |
| Proposed ontology | Product Team | Proposed term; not yet in a glossary (context map: "A new product starts with a proposed ontology") |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has not agreed by consensus to propose | `pt.not-ready.no-consensus-to-propose-venture` | Nothing: nothing is sent |
| A part of the proposal is missing or not approved | `pt.not-ready.venture-proposal-parts-not-approved` | Nothing: nothing is sent |
| A sent proposal is to be withdrawn or sent again after a decline | `pt.undecided.venture-proposal-withdrawal-or-resubmission` | Nothing until the open question is answered |
| Product portfolio management cannot decide on a proposal it has received | Open: the code belongs to the contract for `mgmt:capability/new-venture-authorization` | Open |

## Links

- Capability contracts on each side: [`new-venture-proposal.md`](new-venture-proposal.md); Management side: the contract for `mgmt:capability/new-venture-authorization`, written by the Management Team's agent.
- Specifications: [`../specifications/new-venture-proposal.feature`](../specifications/new-venture-proposal.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: none recorded on venture proposals. Product Team domain map, Product Evolution row "New product & ontology proposals"; Management domain map, Product portfolio management row ("authorizing new ventures").

## Open questions

1. The two context maps word what crosses differently; which wording stands is not chosen here.
2. The row also carries succession and failure decisions. On the Product Team side those concern Product succession & continuity, not this subdomain; whether they cross under this row or need their own is not recorded. This contract does not cover them.
3. Whether a decision is due within any time, and what the team may do meanwhile.
4. Whether Product portfolio management may return a proposal for change instead of deciding it.
5. The Management map's row names "Product Teams" as a whole. The journey's trigger also lets the Technical Team or the Management Team submit a proposal; no row carries those.
6. What passes after authorization (the proposal, the drafted ontology and what the proposing team learned, to whoever takes up the venture) is not carried by this row as worded; see `pt:catalog/contract/authorized-venture-handover`.
