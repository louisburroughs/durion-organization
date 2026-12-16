---
id: pt:catalog/contract/product-handover
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-handover
graph_nodes: [pt:capability/product-handover]
sources:
  - pt:catalog/capability/product-handover
  - pt:catalog/specification/product-handover
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-059)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-044, pt4-066; P-38, R-13)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (bss4-032)
  - ontologies/management/domain-models/reviews/open-register-2/ (Q-052)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-039; R-36, pt3-076; P-54, pt3-059)
---

# Product handover: capability contract

Promises whoever receives a product (a receiving team or successors, the cover the Management Team arranged, or the new members of a rebuilt team) that the product's ontology, knowledge and running procedures pass to them and that the handover is not confirmed until a person has confirmed they are ready. It promises the Management Team that nothing is handed over without its decision, its cover or its rebuild, and that the handover chooses no receiver. It sits in **Product succession & continuity** (Product Team, Product Evolution domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The Management Team's decision on a transfer or split | That the product is to be transferred, or the team split, and to whom | Product portfolio management, Management Team. The context-map row that carries succession decisions ends in New product & ontology proposals (open question 2) | no | when a product is transferred |
| The cover arranged | That cover has been arranged for the product, and who the cover is | Product portfolio management, Management Team (context map, "Cover for a product whose team cannot run it"; event `mgmt:event/product-cover-arrangement/cover-arranged`, open register 2, Q-052) | yes; the identity of the people arranged as cover; held in Product portfolio management | when a product is handed to cover |
| The return of the product to a team | That a product handed to cover comes back to a team | Product portfolio management, Management Team (same row; event `mgmt:event/product-cover-arrangement/product-returned-to-team`, open register 2, Q-052, *Proposed* by this domain and confirmed with the round-2 consent) | no | when a product handed to cover comes back to a team |
| That the team is being rebuilt, and the formed members who have joined | A fact about the team; the identity of each new member | Membership & hiring (the team's own; Team rebuild cooperation, New member onboarding). No context-map row carries it (open question 2) | yes; held in Membership & hiring | when a team is rebuilt |
| The product's ontology and knowledge | The approved catalog, the domain model and context map, and the evidence behind them | The Product Ontology domain (graph edge; Domain modeler, Catalog steward) | *Proposed:* Open: practitioner research material may hold it (open question 7) | always |
| Operational knowledge and running procedures | What is needed to run the product | Site reliability engineer (contributing role) | no | always |
| *Proposed.* The team's vendor arrangements | Which vendors the product depends on, and on what arrangements | Team purchasing coordinator (contributing role) | no | Open (open question 5) |
| *Proposed.* The agreed key dependency findings | What rests with a single holder and so must be passed on by that holder | Product succession & continuity (Key dependency tracking) | yes; held in Product succession & continuity | when findings exist |
| The agreed transfer plan | What passes, in what order and by when; part of the continuity plan | Product succession & continuity (Product continuity planning; Product Evolution 14) | no | to confirm a transfer's handover |
| The complete version history | The whole history of the product's catalog, with its holds | Catalog stewardship & change control (Catalog version history; Product Evolution 14 and 15). No context-map row carries it here (open question 2) | *Proposed:* Open (open question 7) | to confirm a transfer's handover |
| The approved runbooks | The on-call and operating procedures, approved | SRE (On-call and operating procedures; Product Evolution 14). No context-map row carries it here (open question 2) | no | to confirm a transfer's handover |
| The receiving members' on-call duty and production access | That the receiving members are on call and have production access, granted in Identity & access management under Business Support's policy | SRE (on-call); Identity & access management, Business Support Team (`bss:capability/access-provisioning`, `bss:capability/access-revocation`; Product Evolution 15). No context-map row carries it here (open question 2) | yes; who holds access; held in Identity & access management | to confirm a transfer's handover |
| The signed transaction contracts and the approved IP assignment | What a buyer outside Durion is to receive in a sale or spin-off, and nothing beyond it | Product portfolio management, Management Team (`mgmt:journey/product-sale-or-spin-off`, stage 5); the IP assignment approved in Governance (third open register pt3-039). Carried on the row "The signed terms of a product's sale or spin-off that bind the hand-over (what transfers, to whom, and by when) and the approved IP assignment; never the price or negotiation papers", Product portfolio management to Product succession & continuity (fourth open register pt4-066), by the cross-domain contract [`product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms`](../../../management/knowledge-catalog/contracts/product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms.md) | Open: personal data passes only as those contracts and Business Support's privacy policy allow (guarantee 12) | when a product is sold or spun off |
| The receiving team's consensus to take the product | That an existing Product Team receiving the product (a transfer, or a split where the product goes to another team) has agreed by its consensus to take it | Consensus decisions & escalation of the receiving team, recorded by its Consensus facilitator (fourth open register pt4-044) | no | when the receivers are an existing Product Team; not for people arranged as cover or the formed members of a rebuild |
| What changed while the product was in cover | The hand-back from cover: releases made; incidents and their reviews; changed runbooks; catalog changes with their version history and holds; commitments made to customers; vendor arrangements started, changed or ended; access granted during cover and its revocation; open matters. No assessment of any individual (fourth open register P-38, pt4-080, The Board, 11 December 2026; draft) | The cover: while in cover, the people arranged as cover hold `pt:role/continuity-steward` for that product, and that role is accountable for the hand-back (fourth open register R-13, pt4-086) | Open: personal data passes only as Business Support's privacy policy allows (open question 7) | when a product handed to cover comes back to a team |
| The receiving team's acknowledgement of the hand-back | That the team the product returns to has received the hand-back | The receiving team's own Continuity steward, contributing (R-13, option A) | no | to record the hand-back as received |
| That the receivers are ready | A person's confirmation, on the conditions above | The Portfolio steward (`mgmt:role/portfolio-steward`), recorded in this capability (open register, pt-059; third open register R-36, pt3-076, The Board's choice); for an existing Product Team, only after its consensus to take the product is recorded (pt4-044) | no | to confirm the handover |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The handover material | What has been gathered to pass on, for people to check and complete | Continuity steward | Open (open question 7) |
| The product handed over | The product's ontology, knowledge and running procedures | The receivers: the receiving team or successors, the people arranged as cover, or the new members of the rebuilt team. No context-map row carries it (open question 2) | *Proposed:* Open (open question 7) |
| That the handover is confirmed | A fact about the product | Product succession & continuity; Portfolio steward, Product portfolio management (`pt:journey/product-transfer`, stage 7). No context-map row carries it out (open question 2) | no |
| The hand-back from cover, recorded | That what changed while the product was in cover has been handed back to the team the product returns to, with the contents P-38 lists, recorded as a step of this capability (third open register pt3-039; fourth open register P-38, R-13) | Product succession & continuity of the receiving team | *Proposed:* Open (open question 7) |

## Preconditions

1. One of: the Management Team has decided to transfer the product or split the team; the Management Team has arranged cover for a product whose team cannot run it; Product portfolio management is rebuilding the team and a formed member has joined (specification, all four scenarios; capability entry, Starts when); or the Management Team has decided a sale or spin-off and the transaction contracts are signed (scenario "A sale to a buyer outside Durion passes only what the transaction contracts list"; third open register pt3-039, 10 December 2026).
2. The receivers are known (scenarios "A product is handed to the receiving team after the Management Team has decided the transfer" and "A product its team cannot run is handed to the cover the Management Team arranged").
3. To confirm the handover: a person has confirmed that the receivers are ready (scenario "A product is handed to the receiving team after the Management Team has decided the transfer"). For a transfer, readiness means: the transfer plan is agreed, the version history is complete, the runbooks are approved, and the receiving members are on call and have production access (scenario "A transfer's handover is confirmed only on its four conditions"; Product Evolution 14). The Portfolio steward confirms (third open register R-36, pt3-076, The Board's choice).
4. When the receivers are an existing Product Team (a transfer, or a split where the product goes to another team): the receiving team has agreed by consensus to take the product, and the agreement is recorded before the Portfolio steward confirms readiness (scenario "An existing team agrees by consensus before it receives a product"; fourth open register pt4-044, 11 December 2026). The agreement is an input fact, carried by no context-map row: the receiving team's Consensus facilitator (`pt:role/consensus-facilitator`) records it in that team's Consensus decisions & escalation, as a precondition of stage 1, "Planning of the handover", of `pt:journey/product-transfer` (fifth open register pt5-046, 11 December 2026). If the receiving team cannot agree, Business Support's facilitation is tried, then the Management Team decides (E-0 to E-3, K-01); this is not a hiring decision, so that decision binds. The precondition does not apply to people arranged as cover or to the formed members of a rebuild. Any member who moves with the product joins the receiving team only by that team's consensus on membership, which is a hiring decision (K-03, K-04), and is not decided here (`pt-management`'s addition). The register notes the kind may be policy; if The Board treats it so, the same text stands as the recommended option.

## Guarantees

1. Nothing is handed over unless precondition 1 holds; the transfer remains a decision of the Management Team (scenario "Nothing is handed over without the Management Team's decision").
2. The product's ontology and knowledge, and the running procedures, pass to the receivers (scenarios "A product is handed to the receiving team after the Management Team has decided the transfer", "A product its team cannot run is handed to the cover the Management Team arranged" and "The members of a rebuilt team receive the product's knowledge").
3. The handover is confirmed only after a person has confirmed that the receivers are ready; no AI agent confirms it (scenario "A product is handed to the receiving team after the Management Team has decided the transfer"; capability entry, Exceptions: never an AI agent). The confirmation is recorded in this capability and given by the Portfolio steward; that the transfer is complete is recorded in Product portfolio management (scenario "Product handover records the confirmation, which the Portfolio steward gives"; open register, pt-059; third open register R-36).
4. It chooses no receiver: not the receiving team, not the cover, not a member of a rebuilt team (scenario "A product its team cannot run is handed to the cover the Management Team arranged"; capability entry, Exceptions).
5. It moves no member, sets no commitment and holds no TMLU, and ends nobody's employment (scenario "The members of a rebuilt team receive the product's knowledge").
6. It assigns no intellectual property and signs no contract (capability entry, Exceptions; no scenario).
7. During a transfer both teams hold on-call duty and production access for an overlap, so the product is never without someone able to act; the receivers' access is granted and the handing-over team's revoked in Identity & access management, under Business Support's policy, and the handover grants or revokes no access itself (scenario "On-call and access overlap during a transfer"; Product Evolution 15). The overlap ends when the receiving team has carried one full on-call rotation alone without calling the handing-over team, and at the latest 30 days after the handover is confirmed; then the handing-over team's access is removed (scenario "The overlap ends after one rotation and at most 30 days"; third open register P-54, pt3-059, 10 December 2026; draft).
8. The whole catalog history passes to the receivers with its holds (scenario "On-call and access overlap during a transfer"; Product Evolution 15).
9. When the handing-over team has lost most of its people, the remaining members speak for it; if none remain, the role in Product portfolio management that holds the rebuild does, with the people arranged as cover (scenario "A team with no remaining members is spoken for in the handover"; Product Evolution 11).
10. When a product handed to cover comes back to a team, the hand-back of what changed while it was in cover is a recorded step of this capability (scenario "The hand-back from cover is recorded"; third open register pt3-039). It lists releases made; incidents and their reviews; changed runbooks; catalog changes with their version history and holds; commitments made to customers; vendor arrangements started, changed or ended; access granted during cover and its revocation; and open matters. It holds no assessment of any individual, and personal data passes only as Business Support's privacy policy allows (fourth open register P-38). The Continuity steward held by the people arranged as cover is accountable for it; the receiving team's own Continuity steward acknowledges receipt (R-13; same scenario).
11. In a sale or spin-off to a buyer outside Durion, what passes is limited to what the signed transaction contracts and the approved IP assignment list, and personal data passes only as those contracts and Business Support's privacy policy allow (scenario "A sale to a buyer outside Durion passes only what the transaction contracts list"; third open register pt3-039). Guarantees 4 and 6 hold unchanged: the handover chooses no buyer, assigns no IP and signs nothing.
12. In a sale or spin-off to a buyer outside Durion, no customer personal data passes before a privacy check is on record, and records under a legal hold do not leave until the hold is dealt with (scenario "Customer personal data waits for a privacy check and held records stay"; third open register pt3-039, written in by the fourth open register bss4-032). The privacy check is Business Support's (`bss:capability/data-protection-impact-checks`, Privacy & data protection); this capability neither carries out the check nor lifts a hold.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A handover is asked for and the Management Team has not decided a transfer, arranged cover or begun a rebuild, or has not decided a sale or spin-off whose transaction contracts are signed | `pt.not-ready.product-handover-not-decided` (meaning to widen, pt3-039) | Nothing is handed over (guarantee 1) | Bring a succession case to the Management Team (Succession case preparation), or wait for its decision |
| The capability is asked to decide the transfer or to choose who receives the product | `pt.not-permitted.matter-reserved-outside-team` (existing) | No receiver is chosen here (guarantee 4) | Take it to Product portfolio management (Management Team) |
| A handover is asked for and nobody is known to receive the product | `pt.not-ready.product-receivers-not-known` | Nothing is handed over (precondition 2) | Wait for the receiving team, the cover or the formed members to be named and, in a rebuild, to have joined |
| The handover is to be confirmed and no person has confirmed that the receivers are ready | `pt.not-ready.product-receivers-not-confirmed-ready` | The handover is not confirmed (guarantee 3) | Have a person confirm readiness, or go on handing over |
| A member is to move, a commitment to be set, employment to change, intellectual property to be assigned or a contract to be signed by the handover | `pt.not-permitted.not-part-of-product-handover` | None of it is done here (guarantees 5 and 6) | Take it to Membership & hiring, Responsibilities & TMLUs or the Management Team, where each sits |
| *Proposed.* A handover is looked for and none exists for the product | `pt.not-found.product-handover-not-found` | Nothing is changed | Check whether a transfer was decided, cover arranged or a rebuild begun |
| A transfer's handover is to be confirmed and the transfer plan is not agreed, the version history is not complete, the runbooks are not approved, or the receiving members are not on call with production access | `pt.not-ready.transfer-handover-conditions-not-met` (Product Evolution 14) | The handover is not confirmed (precondition 3) | Have the missing condition met where it sits, then ask again |
| The receivers are an existing Product Team and its consensus to take the product is not recorded | `pt.not-ready.receiving-team-not-agreed` (*new*, fourth open register pt4-044) | Readiness is not confirmed and the handover is not confirmed (precondition 4) | Have the receiving team reach consensus; if it cannot, Business Support's facilitation, then the Management Team's decision (E-0 to E-3) |
| In a sale or spin-off, customer personal data is to pass before a privacy check is on record, or records under a legal hold are to leave | `pt.not-ready.buyer-privacy-check-not-on-record` (*new*, bss4-032) | No customer personal data passes and no held record leaves (guarantee 12) | Ask Business Support for the privacy check, or Records management & retention about the hold, then ask again |
| The handover is asked to grant or revoke production access itself | `pt.not-permitted.handover-grants-no-access` (Product Evolution 15) | No access is changed here (guarantee 7) | Ask Identity & access management (Business Support Team) |
| *Proposed.* It must be said whether customer contracts, vendor arrangements, budget or profit participation pass by the handover, or what personal data may pass | `pt.undecided.product-handover-scope` | The ontology with its whole catalog history, knowledge and running procedures pass; on-call and access overlap (guarantees 7 and 8) | Stop and raise the open question (open questions 5 and 7) |

The row for `pt.undecided.team-side-without-members` was removed: who speaks for a team that has lost most of its people is settled (Product Evolution 11; guarantee 9). The row for `pt.undecided.product-receivers-readiness` was removed: the Portfolio steward confirms (third open register R-36, pt3-076).

## Rules enforced

- `mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio`: precondition 1 (rebuild) and guarantee 4.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 5.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantee 6.
- Precondition 1 and guarantees 1 and 4 also rest on the Product Team domain map (Product succession & continuity: "The Management Team decides on splitting the team, recruiting successors, transferring the product") and on the decision that Product portfolio management arranges cover; no policy or invariant in a catalog states either yet.

## Related capabilities

Edges in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-handover` | parallel_with | `pt:capability/new-member-onboarding` | Both at journey stage 4, Transfer of product knowledge; onboarding's graph edge to Product succession & continuity is "reliance on successors being brought up to speed" |
| `mgmt:capability/new-hire-intake` | precedes | `pt:capability/product-handover` | Journey stage 3 before stage 4. Precondition 1 (a formed member has joined) is met by intake's hand-back for a person hired, but also by a transfer, so not `requires` |
| `tech:capability/member-transfer-handover` | precedes | `pt:capability/product-handover` | Journey stage 3 before stage 4, for a member who joins by transfer; mere order |
| `pt:capability/product-handover` | precedes | `pt:capability/tmlu-negotiation` | Journey stage 4 before stage 5; guarantee 5 leaves commitments to TMLU negotiation. Mere order |
| `pt:capability/product-handover` | precedes | `pt:capability/production-infrastructure-operation` | Journey map; production infrastructure operation contract, precondition 3. Stages 1 and 2 before stage 3. Mere order |
| `pt:capability/approved-knowledge-publishing` | parallel_with | `pt:capability/product-handover` | Product Team journey map. Both at stage 2 of `pt:journey/product-transfer`; no source states an order or a dependency |
| `bss:capability/contract-ending-and-transfer-support` | precedes | `pt:capability/product-handover` | `mgmt:journey/product-sale-or-spin-off` stages; `bss:journey/contract-ending-on-product-retirement-or-sale` stages 4 and 6. Stage 3 before stage 5; in the Business Support journey, preparation before carrying out of the retirement or transfer |
| `mgmt:capability/above-limit-contract-signature` | precedes | `pt:capability/product-handover` | `mgmt:journey/product-sale-or-spin-off` stages 4 and 5. Signature is stage 4, transfer of the product stage 5; mere order |

The edge `pt:capability/key-dependency-tracking` precedes `pt:capability/product-handover` is reported in the [key dependency tracking contract](key-dependency-tracking.md).

Edges in `pt:journey/product-transfer` implied by Product Evolution 14 and 15:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-handover` | requires | `pt:capability/product-continuity-planning` | The agreed transfer plan (precondition 3) |
| `pt:capability/product-handover` | requires | `pt:capability/catalog-version-history` | The complete version history (precondition 3; guarantee 8) |
| `pt:capability/product-handover` | requires | `pt:capability/on-call-and-operating-procedures` | Approved runbooks and receiving members on call (precondition 3). In the Product Team graph (basis Product Evolution 14); confirmed for a transfer's handover only, not for the cover handover (open register 2, Q-049) |
| `pt:capability/product-handover` | requires | `bss:capability/access-provisioning` | Receiving members' production access, granted by Identity & access management (precondition 3; guarantee 7) |
| `pt:capability/product-handover` | parallel_with | `bss:capability/access-revocation` | The handing-over team's access is revoked after the overlap (guarantee 7); both teams hold on-call and access for an overlap during a transfer (Product Evolution 15; graph edge, written from this capability) |

## Links

- Capability entry: [`../capabilities/product-handover.md`](../capabilities/product-handover.md)
- Specification: [`../specifications/product-handover.feature`](../specifications/product-handover.feature)
- Rules: [`first-members-and-rebuilding-in-portfolio`](../../../management/knowledge-catalog/policies/first-members-and-rebuilding-in-portfolio.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`../policies/team-manages-its-own-key-person-dependency.md`](../policies/team-manages-its-own-key-person-dependency.md)
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?" and "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"; Management domain map, Decisions from review, "Which Management subdomain arranges cover for a product whose team cannot run it?"
- Cross-domain contracts it relies on: [`mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it`](../../../management/knowledge-catalog/contracts/product-portfolio-management-to-product-succession-continuity-cover-for-a-product-whose-team-cannot-run-it.md) (the Management Team's, for the cover arranged and the return of the product to a team). No row carries what this capability hands over (open question 2). The Management Team's side of the rebuild is `mgmt:catalog/contract/product-team-rebuilding`. The signed terms of a sale or spin-off and the approved IP assignment: [`mgmt:catalog/contract/product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms`](../../../management/knowledge-catalog/contracts/product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms.md).

## Open questions

1. Whether a rebuild is a case of this capability, or the passing of product knowledge to the new members is all New member onboarding: the graph's description names a transfer and cover only; `mgmt:journey/product-team-rebuild` uses both capabilities at stage 4.
2. No context-map row carries the succession decision to Product succession & continuity, the handed-over product to a receiving team or to cover, the confirmation to Product portfolio management, the arrival of formed members from Membership & hiring, the version history from Catalog stewardship & change control, the runbooks from SRE, or the receivers' access from Identity & access management.
3. *Settled (Product Evolution 11):* the remaining members hand over; if none remain, the role in Product portfolio management that holds the rebuild does, with the people arranged as cover. The gap on stage 3 of `pt:journey/product-cover-handover` still states the old question.
4. *Settled (open register, pt-059; third open register R-36, pt3-076, The Board's choice, 10 December 2026):* Product handover is the capability that records the confirmation that the receivers are ready, and the Portfolio steward (`mgmt:role/portfolio-steward`) gives it. What shows readiness for a transfer is settled (Product Evolution 14; precondition 3). R-36 prevails over pt-059 on this point (The Board, round 5b, 15 December 2026, G6); the confirmation is recorded here. *Settled (fourth open register pt4-044, 11 December 2026):* an existing Product Team that receives the product agrees by its consensus first (precondition 4).
5. Whether customer contracts, vendor arrangements, budget and profit participation pass by this capability (gaps on stages 4 and 6 of `pt:journey/product-transfer`). Production access and on-call are settled: they overlap, and Identity & access management grants and revokes access (Product Evolution 15).
6. *Settled in part (open register 2, Q-052, second confirmation cycle; third open register pt3-039, 10 December 2026):* the return of a product handed to cover reaches this capability as a conditional input from Product portfolio management, and the hand-back is a recorded step here (guarantee 10); a sale or spin-off to a buyer outside Durion uses this capability, limited to the signed transaction contracts and the approved IP assignment (precondition 1; guarantee 11). *Settled (fourth open register, The Board, 11 December 2026):* the people arranged as cover hold the Continuity steward role for the product and are accountable for the hand-back, the receiving team's Continuity steward acknowledging receipt (R-13); the hand-back holds P-38's list (guarantee 10). The privacy check before customer personal data goes to a buyer, and the rule that records under a legal hold do not leave until the hold is dealt with, are written in as guarantee 12 (pt3-039; bss4-032). The signed terms of a sale or spin-off and the approved IP assignment now have their row (pt4-066); its cross-domain contract is the Management Team's (linked above).
7. What personal data may pass with product knowledge and customer relationships, in particular to cover from outside the team. No legal point is stated here; US federal and state law (states not listed), Canadian law and the customer contracts would bear on it and no source is in the RAG.
8. Guarantee 6 has no scenario.
9. The kind of pt4-044 (team item or policy) is noted as open by `mgmt-strategy-governance` and this domain; the text stands either way.
