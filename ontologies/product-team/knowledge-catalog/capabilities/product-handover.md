---
id: pt:catalog/capability/product-handover
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-handover]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Evolution, Product succession & continuity; "What the team decides, and what is reserved"; Decisions from review, cover and rebuilding)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from review, cover and rebuilding)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-059)
---

# Product handover

Passing the product and its knowledge to successors or a receiving team once the Management Team has decided on a transfer, or to whoever the Management Team arranges as cover when the team cannot run its product.

In the journey *Rebuilding a Product Team* (stage 4, Transfer of product knowledge) it is where the product's knowledge passes to the members chosen for the rebuilt team. The graph's description names a transfer and cover only; the rebuild use comes from the journey (candidate). See Open questions, 1.

## Where it sits

Subdomain **Product succession & continuity**, in the Product Team's **Product Evolution** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to: the Product Ontology domain (Product Team; "home of the product knowledge handed over"), Membership & hiring (Product Team; "bringing in of successor members") and Product portfolio management (Management Team; "decision on the transfer, or arrangement of the cover that receives the product").

One context-map row touches it: Management Team to Product succession & continuity, "Cover for a product whose team cannot run it", into the Product Team. It carries the cover, not what the team hands to it. See Open questions, 2.

## Roles

- **Accountable:** Continuity steward (`pt:role/continuity-steward`).
- **Contributing:** Site reliability engineer (`pt:role/site-reliability-engineer`; operational knowledge and running procedures for the receiving team); Team purchasing coordinator (`pt:role/team-purchasing-coordinator`; transfer of the team's vendor arrangements); Domain modeler (`pt:role/domain-modeler`; handover of the domain model and context map).
- **In the journeys, from other roles:** Portfolio steward (`mgmt:role/portfolio-steward`; the decision, the cover, the rebuild and the confirmation of the handover); Membership coordinator (`pt:role/membership-coordinator`; onboarding of the new members in a rebuild); Catalog steward (`pt:role/catalog-steward`) and Work coordinator (`pt:role/work-coordinator`) in a transfer.

When the team has lost most of its people, the remaining members do the handover; if none remain, the role in Product portfolio management that holds the rebuild speaks for the team, with the people arranged as cover (decisions from the steward survey, Product Evolution 11).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can prepare knowledge and access transfers; people must pass on tacit knowledge and customer relationships and confirm the receivers are ready."

## Starts when

One of three, each from a source:

- The Management Team decides to transfer the product or split the team (trigger of `pt:journey/product-transfer`).
- The Management Team has arranged cover for a product whose team cannot run it (`pt:journey/product-cover-handover`, stage 3; `mgmt:journey/product-cover-arrangement`, stage 5).
- A Product Team is being rebuilt and the people chosen have been taken in (`mgmt:journey/product-team-rebuild`, stage 4, after stage 3).

It is also used when a product under cover is handed back (`pt:journey/product-cover-handover`, stage 6) and when a product is sold or spun off (`mgmt:journey/product-sale-or-spin-off`, stage 5). Decided in the third open register (pt3-039, 10 December 2026; draft): the hand-back from cover is a recorded step of this capability; a sale to a buyer outside Durion uses it too, once the Management Team has decided the sale and the transaction contracts are signed, and what passes is limited to the signed transaction contracts and the approved IP assignment, with personal data only as those contracts and Business Support's privacy policy allow.

## Ends when

For a transfer: "the receiving team runs the product with its knowledge, contracts and access, and customers see no break in service" (outcome of `pt:journey/product-transfer`), with the handover confirmed (stage 7). For cover: the product keeps running under cover. For a rebuild no source states the end; the journey's outcome is that the team "has enough members to run the product". For a transfer, the handover is confirmed only when the transfer plan (part of Product continuity planning) is agreed, the version history is complete, the runbooks are approved, and the receiving members are on call and have production access (Product Evolution 14). During the transfer both teams hold on-call duty and access for an overlap; Identity & access management grants and revokes access under Business Support's policy; and the whole catalog history passes with its holds (Product Evolution 15).

## Exceptions

Settled by a recorded decision or by the sources:

- **No decision of the Management Team, no cover arranged and no rebuild under way.** Nothing is handed over. Transferring the product, splitting the team and recruiting successors are decided by the Management Team (Product Team domain map, Product succession & continuity; operating model, "Product evolution and succession"); the team brings a succession case, it does not decide one.
- **The capability is asked to choose who receives the product.** It does not: the receiving team or successors follow from the Management Team's decision, cover is arranged in Product portfolio management, and the members of a rebuilt team are chosen there ([policy](../../../management/knowledge-catalog/policies/first-members-and-rebuilding-in-portfolio.md); Management domain map, Decisions from review).
- **A member is to move, a commitment to be set, or employment to change with the handover.** None is done here: members move by Member exchange or selection in Membership & hiring, commitments are negotiated in Responsibilities & TMLUs, and only the Management Team ends employment.
- **Intellectual property is to be assigned or a contract signed above delegated limits.** Reserved outside the team (Product Team domain map, "What the team decides, and what is reserved").
- **Readiness of the receivers is to be confirmed.** A person confirms it in this capability, never an AI agent (the graph's reason for the mode; open register, pt-059). The Portfolio steward (`mgmt:role/portfolio-steward`) gives the confirmation (third open register R-36, pt3-076, The Board's choice; it prevails over pt-059's "Product portfolio management only records the completed transfer", The Board, round 5b, 15 December 2026, G6).
- **The on-call and access overlap after a transfer.** It ends when the receiving team has carried one full on-call rotation alone without calling the handing-over team, and at the latest 30 days after the handover is confirmed; then the handing-over team's access is removed (third open register P-54, pt3-059; draft).
- **A transfer's handover is to be confirmed and one of its four conditions is not met.** It is not confirmed (Product Evolution 14).
- **The handover is asked to grant or revoke production access.** It does not: Identity & access management does, under Business Support's policy (Product Evolution 15).

Not settled; each is an open question:

- The receivers do not accept that they are ready.
- Customer contracts on a transfer between Durion teams (gap on stage 4 of `pt:journey/product-transfer`), and how budget and profit participation move (gap on stage 6).
- The roles that cover from outside the team holds (gap on stage 4 of `pt:journey/product-cover-handover`).
- The shared model registry is not told when the governing team changes (gap on stage 1 of `tech:journey/shared-model-governance-handover`).

## Rules it depends on

- The Management Team decides on splitting the team, recruiting successors and transferring the product: Product Team domain map, Product succession & continuity row and reserved column; context map, design principle 4. No catalog entry states it yet; it is the Management Team's to write.
- Arranging cover for a product whose team cannot run it sits in Product portfolio management: Management domain map and Product Team domain map, Decisions from review. No catalog entry states it yet.
- [First members and rebuilding sit in Product portfolio management](../../../management/knowledge-catalog/policies/first-members-and-rebuilding-in-portfolio.md) (Management Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): a handover ends nobody's employment.
- [IP assignment is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft): a handover assigns no intellectual property.
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft): no TMLU passes with a handover.
- [The team manages its own key-person dependency](../policies/team-manages-its-own-key-person-dependency.md) (Product Team, draft): what rests with a single holder is known from the team's own tracking.

## Used by

- `mgmt:journey/product-team-rebuild`, "Rebuilding a Product Team", stage 4, Transfer of product knowledge.
- Other journeys in the graphs, not taken through phase 5 yet: `pt:journey/product-transfer` (stages 2 and 7), `pt:journey/product-cover-handover` (3 and 6), `pt:journey/ontology-handover-readiness` (4), `mgmt:journey/product-cover-arrangement` (5), `mgmt:journey/product-succession-or-retirement` (4), `mgmt:journey/product-sale-or-spin-off` (5), `bss:journey/contract-ending-on-product-retirement-or-sale` (6), `tech:journey/shared-model-governance-handover` (1).

## Specification

[`../specifications/product-handover.feature`](../specifications/product-handover.feature)

## Contract

[`../contracts/product-handover.md`](../contracts/product-handover.md) (draft)

## Open questions

1. **Whether a rebuild is a case of this capability.** The graph's description names two cases: a transfer the Management Team has decided, and cover. `mgmt:journey/product-team-rebuild` uses the capability at stage 4 for the members chosen for the rebuilt team, and the glossary's "Successor member" (candidate) covers a member who joins "to keep a product supported". Whether the remaining members hand over to the new ones here, or all of it is New member onboarding, is not recorded; the two capabilities share the stage.
2. **No agreed message carries the handover.** The only context-map row is "Cover for a product whose team cannot run it", into the Product Team. Nothing carries the succession decision to Product succession & continuity (the row "proposals ⇄ venture, succession & failure decisions" ends in New product & ontology proposals), the handed-over product to a receiving team or to cover, the confirmation back to Product portfolio management, or the arrival of formed members from Membership & hiring.
3. *Settled (Product Evolution 11):* the remaining members hand over; if none remain, the role in Product portfolio management that holds the rebuild speaks for the team, with the people arranged as cover. Knowledge that was never written down may still have no holder.
4. *Settled (open register, pt-059):* the capability that confirms that the receivers are ready is Product handover: its operation records a person's confirmation on the four conditions of Product Evolution 14 (agreed plan, complete version history, approved runbooks, receiving members on call with production access). pt-059 also said that the Management Team's Product portfolio management only records that the transfer is complete (Legal 12), through `pt:journey/product-transfer`, stage 7. *Settled (third open register R-36, pt3-076, The Board's choice):* the Portfolio steward holds the confirmation; R-36 prevails over pt-059 on this point (The Board, round 5b, 15 December 2026, G6). *Settled (fourth open register pt4-044, 11 December 2026):* when the receivers are an existing Product Team, that team agrees by its consensus to take the product before the Portfolio steward confirms readiness; if it cannot agree, Business Support's facilitation, then the Management Team decides (binding; not a hiring decision). A member who moves with the product joins only by the receiving team's consensus on membership, which is a hiring decision (K-03, K-04). Not for cover or the formed members of a rebuild.
5. **What passes with the product.** The ontology with its whole catalog history and holds, product knowledge and running procedures pass; on-call and production access overlap and are granted and revoked by Identity & access management (Product Evolution 15). Whether customer contracts, vendor arrangements, budget and profit participation pass by this capability or by the others the transfer journey uses is not recorded; two of them are journey gaps.
6. **Handing back and selling.** *Settled in part (third open register pt3-039, 10 December 2026):* the hand-back from cover is a recorded step here, and a sale to a buyer outside Durion uses this capability, limited to the signed transaction contracts and the approved IP assignment. *Settled (fourth open register, The Board, 11 December 2026):* while in cover, the people arranged as cover hold the Continuity steward role for the product and are accountable for the hand-back; the receiving team's own Continuity steward acknowledges receipt (R-13). The hand-back lists releases made, incidents and their reviews, changed runbooks, catalog changes with version history and holds, commitments made to customers, vendor arrangements started, changed or ended, access granted during cover and its revocation, and open matters; it holds no assessment of any individual (P-38). In a sale, no customer personal data passes before a privacy check is on record, and records under a legal hold do not leave until the hold is dealt with (pt3-039, written in by bss4-032). The signed terms and the approved IP assignment arrive on the row from Product portfolio management drawn by pt4-066.
7. **Personal data.** Product knowledge may hold practitioner research material, and customer relationships concern named people at customers. What may pass, and to cover from outside the team, is not recorded. No legal point is stated here; no source in the RAG covers what US federal or state law (states not listed) or Canadian law would require, or what customer contracts allow.
8. **Role question, parked:** who holds the Continuity steward role outside cover is a role question for the Management domain map's open questions (R-13 settles only that the people arranged as cover hold it while in cover).
