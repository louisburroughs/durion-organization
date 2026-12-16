---
id: pt:catalog/contract/team-vendor-management
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/team-vendor-management
graph_nodes: [pt:capability/team-vendor-management]
sources:
  - pt:catalog/capability/team-vendor-management
  - pt:catalog/specification/team-vendor-management
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-082)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-088)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-030, R-34, R-37, P-06)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-040, pt4-053, pt4-054)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-32)
---

# Team vendor management: capability contract

Promises a Product Team, and those who ask it about its vendors, that the team vendor record holds only signed contracts with the team's own vendors, entered on the accountable role's approval, and that the record follows the retention and legal-hold rules. Written for `bss:journey/contract-request-to-signature`, stage 8 ("Filing of the signed contract"); performance review and renewal were read from the other journeys and are left open. The capability sits in **Purchasing & outside services** (`pt:subdomain/purchasing-outside-services`). It is a draft of a candidate capability; all roles named are candidates, and "team vendor record" and the grouping of inputs and outputs are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The signed contract | That a contract with an outside service provider has been signed, and the contract | Outside service contracting (same subdomain), which receives the signature result (steward survey, Finance 12) on the two-way rows "Vendor contracts for the signature-limit check ...; signature within the limit, and the signature result back" (Business Support Team) and "Above-limit purchases for decision and signature; the signature result back" (Management Team) | *Proposed:* Open: yes where the provider, its signatory or its contact is a person; held in Purchasing & outside services | always, to file a vendor |
| The drafted entry | The provider, its contract and the dates that matter for it, as drafted for the record | Purchasing & outside services; Team purchasing coordinator | *Proposed:* Open, as above | always |
| The approval of the entry | That the accountable role approves or declines the drafted entry | Team purchasing coordinator | no | always, before an entry stands |
| Vendor-management advice | Business Support's advice on a vendor | Vendor management (Business Support Team), over the row "sourcing and vendor advice" | no | when the team asks for it |
| Retention and legal-hold rules | How long vendor and purchase records are kept, and any hold that suspends disposal | Records management & retention (Business Support Team). Open: no context-map row carries them | no | when disposal is asked for |
| The renewal advice-not-ready warning | That renewal advice is not ready and a notice date is near; unapproved advice is not released (Procurement Advisory 3). Sent 30 days before the notice date the team stated, or at once, if the notice date the team states is already fewer than 30 days away, and again 7 days before if the advice is still not ready; only one warning is sent if the notice date is 7 days away or less (third open register, P-06, The Board, 10 December 2026; fourth open register, bss4-040, 11 December 2026; draft) | Vendor management (Business Support Team), over the row "sourcing and vendor advice" | no | before a notice date, when the advice is not ready |
| Renewal and exit advice | Business Support's approved advice on whether and how to renew, renegotiate or end a vendor relationship; consumed here for the renewal side, as `bss:event/renewal-and-exit-advice/renewal-and-exit-advice` (the exit side is consumed by Team vendor exit planning) | Vendor management (Business Support Team), over the row "sourcing and vendor advice" | no | when the team asked for it; a conditional input, never a precondition of a renewal or an order (pt3-030) |
| The team's consensus on a renegotiation or an exit | That the Product Team has agreed by consensus to renegotiate with, or leave, a team vendor (R-37) | Consensus decisions & escalation (`pt:capability/consensus-decision-making`); recorded by the Consensus facilitator (R-34) | no | for a renegotiation or an exit |
| The budget headroom and the outside-buying limit | Whether a renewal on unchanged terms fits the team budget and the published outside-buying limit | Team budget & P&L (Team finance steward, row "spend within budget"); the limit as published in the service catalog | no | for a renewal on unchanged terms |
| The summary of an incident's outcome | The outcome of a security incident at a vendor and the notification decision, without the incident record (Procurement Advisory 10; agreed with `bss-data-management-security`, pt-082) | Security operations & incident response and Privacy & data protection, in Data Management & Security (Business Support Team), through vendor failure advice, stage 6, on the row "Summary of an incident's outcome and the notification decision, without the incident record" (pt-082) | no: the summary only, not the record | when a vendor fails because of an incident; a conditional input, never a precondition |
| Contract support's help with a single vendor's exit | Help ending one team vendor's contract, and what the contract obliges on the return of data (Legal 11) | Contract support (Business Support Team), through Contract ending and transfer support. Open: no context-map row carries it | *Proposed:* Open, as above | when the team asks for help to end a vendor's contract |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The team vendor record entry | That the provider is a team vendor, with its signed contract | Purchasing & outside services; Team purchasing coordinator | *Proposed:* Open, as above |
| The team's vendors, on request | Which vendors the team has and the contracts with them | Purchasing & outside services. The journeys also show it read by Contract support, Procurement and Product succession & continuity; no context-map row carries it there (question 3) | *Proposed:* Open, as above |
| The renewal decision | That a team vendor is renewed on unchanged terms, is to be renegotiated, or is to be left, recorded against the team vendor, with who decided it (the Team purchasing coordinator, or the team's consensus decision id) | Purchasing & outside services; for an exit, Team vendor exit planning (same subdomain) | no |

## Preconditions

1. To file a vendor: the contract with the provider has been signed, under the delegated authority within the limits or by the Management Team above them (scenario "A signed contract is filed and the provider becomes a team vendor"; made true at stage 7 by `bss:capability/signature-routing` or `mgmt:capability/above-limit-contract-signature`).
2. Before an entry stands: the Team purchasing coordinator has approved it (same scenario; rests on the candidate mode in the graph).
3. Before vendor records are disposed of: no legal hold covers them (scenario "Vendor records under a legal hold are kept"). The retention period is Open (question 5).
4. To record a renewal decision (third open register, pt3-030 and R-37, The Board, 10 December 2026): for a renewal on unchanged terms, the Team purchasing coordinator decides and the renewal fits the team budget and the outside-buying limit; for a renegotiation or an exit, the Product Team has agreed it by consensus (scenarios "The Team purchasing coordinator renews a team vendor on unchanged terms" and "A renegotiation or an exit stands only on the team's consensus").

## Guarantees

1. Once approved, the signed contract is recorded in the team vendor record and the provider is a team vendor (scenario "A signed contract is filed and the provider becomes a team vendor").
2. A contract that is not signed is never recorded as a vendor contract, and a drafted entry that is not approved does not stand (scenario "A contract that is not signed is not filed as a vendor contract"; precondition 2).
3. A vendor every product depends on is never recorded as a team vendor; its contract and the relationship stay with Procurement, which publishes which vendors are shared and holds their contracts; an exit from a shared vendor is decided by the Management Team, and a product's end leaves shared vendors untouched (scenario "A vendor every product depends on is not a team vendor"; Finance 13).
4. Advice about a vendor never approves or refuses anything; the record changes only on the Team purchasing coordinator's approval (scenario "Vendor advice leaves the decision with the team").
5. Vendor and purchase records under a legal hold are kept (scenario "Vendor records under a legal hold are kept").
6. It signs nothing and pays nothing: signature is under the delegated authority or the Management Team's, and the Management Team's Payables pays (domain map, Finance; entry, Exceptions). No scenario of its own.
7. A renewal, a renegotiation or an exit of a team vendor is decided in this subdomain; the team is always warned before a notice date when renewal advice is not ready, and unapproved advice is not released (scenario "The team is warned before a notice date when renewal advice is not ready"; Legal 10; Procurement Advisory 3).
8. A single team vendor's exit is helped by Contract support, and what the vendor's contract obliges on the return of data passes to the capability that recovers the data, `pt:capability/vendor-data-recovery` (DevOps; open register bss-037); Contract support's help ends nothing for the team (scenario "A single team vendor's exit is helped by Contract support"; Legal 11).

9. A summary of an incident's outcome and the notification decision, without the incident record, is a conditional input to the team's handling of a failing vendor and never a precondition of anything here; the operation `record-vendor-incident-summary` records its receipt (pt-082, 9 December 2026; scenario "An incident summary is taken in and holds nothing up").

10. A renewal decision is recorded only as R-37 sets it: the Team purchasing coordinator renews on unchanged terms within budget and limit; a renegotiation or an exit stands only on the team's consensus, never on the coordinator alone, a vote or a tie-breaker. Renewal advice is a conditional input and never a precondition of the decision or of an order (pt3-030). Recording the decision signs nothing, gives no notice and pays nothing; an exit then follows Team vendor exit planning (same scenarios, and "Renewal advice is an input, never a precondition").

11. A renegotiated contract, or a signed amendment, that changes the price, the term, the scope or the terms is measured against the outside-buying and delegated signature limits again, as if it were a new contract, on its new total value and its new term (P-31; P-31, R-31, P-11, P-13 and R-37 here are the third open register's numbers). It passes signature routing again, measured as it will stand after the change; above either limit it takes the above-limit route (R-31: the CEO decides; the Corporate secretary records the exception and returns it to the team); the P-11 results are on record again before signature (P-13's re-check rule). An amendment that changes none of these (for example a new contact address) is not re-measured, and nor is a renewal on unchanged terms (R-37). (Fourth open register, pt4-054, consent, 11 December 2026; confirmed as the rule by The Board, fifth open register, P-32 option A, 11 December 2026; draft). Scenario "A renegotiated vendor contract is measured against the limits again".

It promises nothing about a vendor's performance or about when a review is due (question 4).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A contract is offered for the record and it has not been signed (precondition 1) | `pt.not-ready.vendor-contract-not-signed` (*new*) | Nothing is recorded as a vendor contract (guarantee 2) | Have the contract signed first |
| A team vendor is asked about and only a drafted entry exists that has not been approved (precondition 2) | `pt.not-ready.vendor-record-entry-not-approved` (*new*) | The draft is not given as the record | Take the draft to the Team purchasing coordinator |
| The Team purchasing coordinator declines the drafted entry | `pt.declined.vendor-record-entry-not-accepted` (*new*) | The draft does not stand; the record is unchanged | Correct the draft and propose it again |
| The contract offered is with a vendor every product depends on | `pt.not-permitted.shared-vendor-stays-with-procurement` (*new*) | The vendor is not a team vendor (guarantee 3) | Procurement (Management Team) holds the contract and the relationship |
| *Proposed.* A vendor or a vendor contract is looked for and the record holds none | `pt.not-found.team-vendor-not-found` (*new*) | Nothing is returned | Check whether a contract was signed and filed |
| Disposal is asked for and a legal hold covers the records (precondition 3) | `pt.declined.vendor-records-under-legal-hold` (*new*) | The records are kept (guarantee 5) | Wait for Records management & retention to lift the hold |
| *Proposed.* Disposal is asked for and the retention schedule sets no period for vendor and purchase records | `pt.undecided.vendor-record-retention-period` (*new*) | The records are kept | Stop and raise the open question (question 5) |
| *Proposed.* The team's vendor record is to be read by a subdomain outside Purchasing & outside services that no context-map row links for it | `pt.undecided.signed-vendor-contract-handover-not-agreed` (*new*; narrowed in open register 2: the signed contract's arrival is settled by Finance 12 and no longer raises it) | Nothing crosses on an unrecorded link | Stop and raise the open question (question 3) |
| A renegotiation or an exit is to be recorded and the team has not reached consensus on it (precondition 4) | `pt.declined.consensus-not-reached` (existing) | Nothing is recorded; the vendor relationship is unchanged (guarantee 10) | Bring it to the team's consensus decision; if the team cannot agree, the common route applies: Business Support's facilitation, then the Management Team's decision, which binds the team once the team and facilitation have both failed (K-03) |
| A renewal on changed terms, or outside the team budget, is to be recorded on the Team purchasing coordinator's decision alone | `pt.not-permitted.renewal-beyond-coordinator-authority` (existing; fourth open register, pt4-053) | Nothing is recorded (guarantee 10) | Bring it to the team's consensus as a renegotiation, or confirm the budget first |
| A renewal is above the outside-buying limit and the Management Team has not decided it | `pt.not-ready.above-limit-item-not-decided` (existing) | Nothing is recorded as renewed | Send it to the Management Team for its decision (Above-limit purchase decision) |

Retired here (third open register, pt3-030, once R-37 was answered): `pt.undecided.vendor-renewal-decision-route`, no replacement.

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: precondition 1, guarantees 2 and 6.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 3 (point 1) and the team's own vendors (point 2).
- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 4.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3, guarantee 5.
- Precondition 2 rests on the candidate mode in the graph, not on a catalog rule.

## Related capabilities

Edges within `bss:journey/contract-request-to-signature` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/outside-service-contracting` | precedes | `pt:capability/team-vendor-management` | The signature result goes to Outside service contracting, and a provider becomes a team vendor only once the contract is signed (steward survey, Finance 12). Replaces a `requires` on `bss:capability/signature-routing`: the signed contract (precondition 1) reaches this capability from Outside service contracting, not from Signature routing, which Outside service contracting `requires` (conflict 10). Not adjacent in this journey; in the graph |
| `pt:capability/team-vendor-management` | precedes | `pt:capability/team-risk-reporting` | A vendor recorded here comes before the team's risk report on it (`pt:catalog/contract/team-risk-reporting`; leftovers L3). Not in this journey; in the graph |
| `mgmt:capability/above-limit-contract-signature` | precedes | `pt:capability/team-vendor-management` | Stage 7 before stage 8; applies only to a contract above the limits, so not `requires` |
| `pt:capability/team-vendor-management` | parallel_with | `mgmt:capability/corporate-records-keeping` | Both in stage 8, and both in stage 5 of `pt:journey/outside-service-contracting`; no source shows either using the other's output |

Not reported: edges to `pt:capability/customer-contract-register` and `mgmt:capability/shared-vendor-contract-ownership` (same stage, but each files a different kind of contract; they are alternatives, not parallel work).

## Links

- Capability entry: [`../capabilities/team-vendor-management.md`](../capabilities/team-vendor-management.md)
- Specification: [`../specifications/team-vendor-management.feature`](../specifications/team-vendor-management.feature)
- Rules: [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md); [`procurement-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md); [`contract-signature-by-delegated-authority-or-the-management-team`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Who places a team's orders and manages its vendors?"; "How far do legal holds and the retention schedule reach?".
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`](../../../business-support/knowledge-catalog/contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (Business Support's; carries the advice). None is written here: this capability exposes nothing over a context-map row.

## Open questions

For the steward:

1. Settled (Legal 10; third open register, R-37 and pt3-030, The Board, 10 December 2026): such decisions are taken in Purchasing & outside services. The Team purchasing coordinator renews on unchanged terms within budget and limit; a renegotiation, an exit and the exit plan are the team's by consensus. Precondition 4, guarantee 10, three scenarios and the operation `record-vendor-renewal-decision` follow.

Parked:

2. Settled (Finance 12; checked in open register 2, confirmation 16): the signature result goes to Outside service contracting, which passes the signed contract on inside the subdomain, and a provider becomes a team vendor only once signed. The result comes back on the two-way rows already drawn to Business Support (signature within the limit) and to the Management Team (above-limit signature).
3. **Who else may read the team's vendor record** (Contract support, Procurement, Product succession & continuity, Payables): no context-map row carries it.
4. **What a performance review tests and how often.**
5. **The retention period for vendor and purchase records**, and the jurisdictions it depends on (US federal and the states involved, which are not listed; Canada).
6. **Where the signed copy is kept** (the team, Corporate records keeping, or both). Needs agreement from `mgmt-strategy-governance`.
7. **Personal data** where a vendor, its contact or its signatory is a person.
