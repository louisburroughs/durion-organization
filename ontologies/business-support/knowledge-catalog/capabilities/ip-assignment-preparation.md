---
id: bss:catalog/capability/ip-assignment-preparation
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/ip-assignment-preparation]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, bss:catalog/policy/legal-advice-from-third-party-expert-service, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, mgmt:catalog/contract/ip-ownership-and-assignment-approval, mgmt:catalog/contract/product-sale-and-spin-off, ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11)]
---

# IP assignment preparation

Prepares IP assignments for Management Team approval, including those the sale or spin-off of a product needs.

## Where it sits

Intellectual property support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: IP recorder (`bss:role/ip-recorder`), "recording Durion's intellectual property and its origin, and ... preparing IP assignments and registrations for Management Team approval".
- Contributing: Contract counsel (`bss:role/contract-counsel`), "IP clauses that decide ownership".
- In `mgmt:journey/product-sale-or-spin-off`, stage 2, the Portfolio steward (`mgmt:role/portfolio-steward`) appears beside the IP recorder: the approval of the assignment and the decision on the sale sit in Product portfolio management.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Drafting an assignment is legal judgement by the outside service; a role holder checks it before Management Team approval." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

Intellectual property needs to move into or out of Durion (`bss:journey/ip-assignment`: "A contractor, employee, partner, acquisition, sale or spin-off needs IP to move into or out of Durion").

In `mgmt:journey/product-sale-or-spin-off`, stage 2, "Preparation of the IP assignments": after the strategic case for the move (stage 1), the assignments the sale or spin-off needs are prepared. Whether preparation waits for a recorded decision to sell is open (open question 2).

## Ends when

The assignment, drafted by the third-party expert service and checked and approved by the IP recorder, has been handed to Product portfolio management for approval (context maps, "IP assignments for approval"). The approval itself is `mgmt:capability/ip-ownership-and-assignment-approval`.

## Exceptions

Settled by a recorded source:

- **Preparing is not approving and not assigning.** Intellectual property support "prepares; it does not approve"; no intellectual property is assigned without the Management Team's approval ([Management policy](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), points 2 to 4).
- **A declined assignment comes back to be prepared again.** "Preparing it again stays with Intellectual property support" (Management contract `mgmt:catalog/contract/ip-ownership-and-assignment-approval`, guarantee 3).
- **A licence of Durion's intellectual property to others is not prepared as an assignment.** Licensing is out of scope for now (Management domain map, Decisions from review; Management policy, point 5).
- **The drafting judgement is the outside service's;** the IP recorder instructs it and checks what comes back ([policy](../policies/legal-advice-from-third-party-expert-service.md)).
- **The IP clauses that decide ownership come from Contract support** (context map, section 1, "Contract support | Intellectual property support | IP clauses"). Both sit in Legal, which shares one model.

Not settled; each is an open question:

- The outside service cannot deliver, or delivers late.
- The IP recorder does not accept the draft.
- How the Management Team's decision reaches Intellectual property support (the context-map row is one-way).
- Which role signs an approved assignment (gap in `bss:journey/ip-assignment`, stage 3).
- The need for the assignment falls away (for example, a sale is abandoned).

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Assigning intellectual property is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft).
- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../../../management/knowledge-catalog/policies/product-level-and-company-level-moves.md) (Management Team, draft): the decision on the sale or spin-off is not taken here.

## Used by

- `mgmt:journey/product-sale-or-spin-off`, stage 2, "Preparation of the IP assignments"
- `bss:journey/ip-assignment`, stage 2, "Preparation of the assignment"
- `bss:journey/contract-ending-on-product-retirement-or-sale`, stage 4, "Preparation of notices, terminations and assignments"
- `mgmt:journey/ip-assignment-approval`, stage 1, "Preparation of the assignment"

## Specification

[`../specifications/ip-assignment-preparation.feature`](../specifications/ip-assignment-preparation.feature)

## Contract

[`../contracts/ip-assignment-preparation.md`](../contracts/ip-assignment-preparation.md) (draft). The hand-over for approval is in the cross-domain contract [`../contracts/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md`](../contracts/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md) (draft).

## Evidence

The RAG holds no source on what an assignment of intellectual property needs to be valid, in the US (federal law and the states involved, which are not listed) or in Canada. This entry states no law.

## Open questions

1. Is the third-party expert service the "External law firms" party of the context map ("External law firms | Intellectual property support | specialist advice | Two-way"), or a separate one? (Same question as the policy's open question 1.)
2. In the sale journey, does preparation start on the strategic case (stage 1) or only once a decision to sell or spin off is recorded? How that decision is reached is itself open (`mgmt.undecided.product-sale-decision-authority`).
3. The journey prepares the assignments (stage 2) before the transaction contracts are drafted and negotiated (stage 3), yet "contracts decide who owns what": the IP clauses of the transaction contracts are an input to the assignment. Which comes first is not recorded. `bss:journey/contract-ending-on-product-retirement-or-sale` puts both in one stage.
4. *Closed (second confirmation cycle, 10 December 2026, Q-107):* the Management Team's decision (approved or declined) comes back on the two-way row "IP assignments and registrations for approval; the decision back"; `bss.undecided.ip-assignment-decision-return-message` is retired. The Management event that carries it is still to be named by Governance.
5. *Closed by conflict 11:* Durion's IP record is the one record kept in Intellectual property support (`bss:capability/ip-recording`) for Product portfolio management, which owns the IP; `mgmt.undecided.ip-record-holder` is retired (the Management Team's file). The record tells this capability which assets a product's assignment must cover.
6. A buyer, or a spin-off entity, is an external party no context map names. How the assignment's other party is identified, and whether its terms reach Business Support directly or through Product portfolio management, is not recorded.
7. Where the other party is a person, the assignment holds personal data (the party's identity). Which subdomain holds it, and what may go to the outside service, is not recorded.
8. What happens when the outside service cannot deliver, and whether any time limit applies.
9. What the IP recorder's check covers (that the assignment names the right assets and parties, or also its legal soundness) is not recorded.
10. Whether a prepared assignment is kept, where and for how long (the retention schedule sets no period for it).
11. *Closed (Q-107):* registrations take the same row, and the one cross-domain contract is widened to registrations, keeping its id.
