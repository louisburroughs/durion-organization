---
id: pt:catalog/contract/outside-service-contracting
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/outside-service-contracting
graph_nodes: [pt:capability/outside-service-contracting]
sources:
  - pt:catalog/capability/outside-service-contracting
  - pt:catalog/specification/outside-service-contracting
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - bss:catalog/policy/procurement-advice-is-advisory
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/contract/contract-drafting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-27)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-053, Q-063, Q-100)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-024, pt3-031, P-11, P-13, P-31, R-31, R-37)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-054, P-03)
  - ontologies/management/domain-models/reviews/open-register-4/register-business-support.md (bss4-029)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-32)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-045)
---

# Outside service contracting: capability contract

Promises a Product Team, and those who draft and sign for it, that the team's request for a vendor contract carries the deal the team wants, that agreed terms bind nobody until signed, and that a contract above the delegated limits goes to the Management Team for signature. Written for `bss:journey/contract-request-to-signature`, stage 1 ("Intake of the contract request"); the capability's other journeys were read for triggers only. The capability sits in **Purchasing & outside services** (`pt:subdomain/purchasing-outside-services`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The decision to engage a provider | That the team has decided to engage an outside service provider that needs a contract | The Product Team; Team purchasing coordinator. *Proposed:* Open: whether it is a collective decision (question 5) | no | always |
| The deal facts | What the contract is for, with which provider, and the commercial terms the team wants | Team purchasing coordinator | *Proposed:* Open: yes where the provider, its signatory or its contact is a person; held in Purchasing & outside services (question 6) | always |
| The budget effect of the commitment | What the contract's commitments mean for the team's budget | Team budget & P&L; Team finance steward (row "spend within budget") | no | always (graph, contributing role) |
| The draft contract | A draft, not signed, approved by the Contract counsel; defined by `bss:catalog/contract/contract-drafting` | Contract support (Business Support Team). *Proposed:* Open: no context-map row carries it to this subdomain (question 2) | *Proposed:* Open, as above | when the team asked for one |
| The terms agreed with the provider | That the team and the provider have agreed the terms of the contract | External party: outside service provider (row "services within limits"); Team purchasing coordinator | *Proposed:* Open, as above | before the contract is passed on for signature |
| The signature result | Signed, or returned unsigned with reasons (Finance 12) | The signer: within the limit, a Contract support role on Governance's list of signatories; above it, the Management Team (Legal 1). Above the limit on the row "Above-limit purchases for decision and signature" (pt3-031); within the limit, *Proposed:* open: no row carries it back | *Proposed:* Open, as above | after the contract is passed on for signature |
| The chosen hosting or provider | The hosting or provider Product engineering chose as an architecture choice, to be bought here (Product Development 16) | Product engineering (`pt:capability/architecture-and-framework-selection`). *Proposed:* Open: no context-map row yet | no | when the contract is for hosting or a provider chosen there |
| The list of shared vendors | Which vendors every product depends on, published by Procurement (Finance 13) | Procurement (Management Team), over the row "Contracts with vendors every product depends on" | no | before a provider is chosen |
| Vendor selection guidance | The criteria and steps for the team's choice of vendor, as advice (`bss:catalog/policy/procurement-advice-is-advisory`) | Vendor management (Business Support Team; `bss:capability/vendor-selection-guidance`), row "sourcing and vendor advice", as the event `bss:event/vendor-selection-guidance/vendor-selection-guidance` (open register 2, Q-053, 10 December 2026) | no | when the team asked for it; never a precondition |
| The signed-off result of a vendor check | The result of the vendor security check Security policy & risk signed off, as advice before the team's choice; not an approval of the purchase (Data Management & Security 12) | Security policy & risk (Business Support Team; `bss:capability/vendor-security-requirements`, which holds the check: Q-100 option (a), The Board's answer C-27, 10 December 2026), on the two-way row "Purchasing & outside services \| Security policy & risk", as the event `bss:event/vendor-security-requirements/vendor-assessment-result-approved` (emitted by `approve-vendor-assessment-result`) under the cross-domain contract `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check` (third open register, bss3-024, 10 December 2026) | no | when the team asked for a check; conditional, never a precondition of the request (bss3-024). Before signature, P-11 applies (precondition 4) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request for a contract | The team's request, with the deal facts | Business Support Team, at Service request intake (journey stage 1; row "service catalog, service levels", two-way). *Proposed:* Open: the row names no contract request (question 2) | *Proposed:* Open, as above |
| The record of the agreed terms | That terms are agreed with the provider, and that nothing is signed | Purchasing & outside services; Team purchasing coordinator | *Proposed:* Open, as above |
| The contract passed on for signature | The agreed contract | Contract support's signature routing (Business Support Team; `bss:capability/signature-routing`), which holds the one check against the delegated signature limit: within the limit a Contract support role on Governance's list of signatories signs; above it the contract goes to Management Team signature (Legal 1; Service Management 7) | *Proposed:* Open, as above |
| The request for a vendor check | Which vendor, for what purchase or renewal, with the vendor's evidence | Security policy & risk (Business Support Team; `bss:capability/vendor-security-requirements`), on the two-way row "Purchasing & outside services \| Security policy & risk", as `pt:event/outside-service-contracting/vendor-check-requested` under `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check` (fourth open register, bss4-029; draft name) | no; *Proposed:* Open whether the evidence can hold personal data (that contract's open question 2) |
| The signed contract, for the vendor record | That the contract is signed, so the provider may become a team vendor (Finance 12) | Team vendor management (same subdomain) | *Proposed:* Open, as above |

## Preconditions

1. The team has decided to engage an outside service provider that needs a contract (scenario "The team asks for a contract for an outside service it has decided to engage"; trigger of `pt:journey/outside-service-contracting`).
2. Before a contract is passed on for signature: terms are agreed with the provider (scenarios "A contract above the delegated limits goes to the Management Team for signature" and "A contract within the delegated limits is not sent to the Management Team").
3. Before a contract is signed: Contract support's signature routing has tested it against the published delegated signature limit, by the one check that this capability calls and does not repeat (same scenarios; made true by `bss:capability/signature-routing`, which reads the limit `mgmt:capability/delegated-limit-setting` sets and `bss:capability/delegated-limits-publication` publishes; Legal 1; Service Management 7). The limit has no value today (question 4).
4. Before a team signs its own vendor contract inside its limits, these results are on record (third open register, P-11, The Board, 10 December 2026; status draft): compliance screening, always; the vendor security check, if the vendor gets personal or restricted data; a privacy check, if the contract involves personal data; and any legal obligation the register lists. Trade advice is needed only if raised. Signature routing checks only that the results that apply are on record, without judging them (guarantee 10). The vendor check result itself stays a conditional input of the request, never a precondition of it (bss3-024). Under P-13, a vendor that receives no personal or restricted data needs only a self-declaration, recorded with the purchase.
5. Before a renegotiated contract, or a signed amendment, that changes the price, the term, the scope or the terms is signed: it has been measured against the outside-buying and delegated signature limits again, as if it were a new contract, on its new total value and its new term (P-31; P-31, R-31, P-11, P-13 and R-37 here are the third open register's numbers), and it passes signature routing again, measured as it will stand after the change. Above either limit it takes the above-limit route (R-31: the CEO decides; the Corporate secretary records the exception and returns it to the team), and the P-11 results are on record again before signature (P-13's re-check rule, precondition 4). An amendment that changes none of these (for example a new contact address) is not re-measured, and nor is a renewal on unchanged terms (R-37). (Fourth open register, pt4-054, consent, 11 December 2026; confirmed as the rule by The Board, fifth open register, P-32 option A, 11 December 2026; draft.) Scenario "A changed contract passes signature routing again before it is signed".

## Guarantees

1. The request for a contract carries the commercial terms the team wants; whether to enter the deal, with whom and on what commercial terms stays with the Product Team (scenarios "The team asks for a contract for an outside service it has decided to engage" and "Contract support leaves the deal with the team"; `bss:catalog/contract/contract-drafting`, guarantee 6).
2. Agreed terms bind nobody: until the contract is signed the corporation is not bound and the provider is not a team vendor. Agreeing terms is never a signature (scenario "Agreed terms bind nobody until the contract is signed"; Business Support's signature policy, point 1).
3. A contract above the delegated signature limit goes to the Management Team for signature and is never signed under the delegated authority (scenario "A contract above the delegated limits goes to the Management Team for signature"; same policy, point 3; domain map, reserved column).
4. A contract within the delegated signature limit is signed under the delegated authority, by a Contract support role on Governance's list of signatories, and is not brought to the Management Team (scenario "A contract within the delegated limits is not sent to the Management Team"; same policy, point 2; Legal 1).
5. The budget effect of the contract's commitments is made known to the Team finance steward (entry, Roles; graph edge; context-map row "spend within budget"). No scenario: what follows when the commitment does not fit is not recorded (question 5).

6. The signature result, signed or returned with reasons, comes back to this capability; the provider becomes a team vendor only once the contract is signed, and a returned contract leaves it outside the team's vendors (scenarios "The signature result comes back to the team" and "A contract returned with reasons leaves the provider outside the team's vendors"; Finance 12).
7. The team reads Procurement's list of shared vendors first and considers a shared vendor that covers the need first, but is not bound to it; a shared vendor's contract stays with Procurement (scenario "Shared vendors are considered first but do not bind the team"; Finance 13; needs agreement from `mgmt-shared-operations`).
8. The contract is tested against the delegated signature limit only by the one check in Contract support's signature routing, which this capability calls and keeps no check of its own; the check reads the value published in the service catalog, and routing above the limit is not an approval; above the limit the team may plan the contract and the Management Team decides it (scenario "A contract is tested by the one check of the limit"; Finance 11; Legal 1; Service Management 7).
9. Hosting or a provider that Product engineering chose as an architecture choice is contracted for here, with the chosen provider; the choice is Product engineering's and the purchase this subdomain's (scenario "Hosting or a provider chosen in Product engineering is bought here"; Product Development 16).
10. A team's own vendor contract, within the team's limits, needs no supplier risk result from Procurement; Signature routing checks only that the results that apply to that route are on record, without judging them. The supplier risk condition covers the corporation's own purchases and the vendors every product depends on, whose result Procurement produces (`mgmt:capability/supplier-risk-and-exit-planning`). On request Procurement Advisory gives the team guidance and a checklist; the team makes and keeps its own result, nobody outside the team approves it, and the team vendor's risk reaches Enterprise risk through the team's own risk report (scenarios "A team's own vendor within its limits needs no supplier risk result from Procurement" and "The team makes and keeps its own supplier risk result"; decided 9 December 2026, open point 2).

11. The team may ask Security policy & risk for a vendor check, sending which vendor, for what purchase or renewal, and the vendor's evidence; asking is the team's choice, nothing waits for the request, and the result it gets back is advice, never an approval of the purchase (scenario "Asking for a vendor check is the team's choice"; bss3-024; fourth open register, bss4-029).

It promises nothing about the provider's performance, or about payment: the Management Team's Payables pays (domain map).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A contract is asked for and the team has not decided to engage a provider (precondition 1) | `pt.not-ready.outside-service-engagement-not-decided` (*new*) | No request is made of the Business Support Team | Have the team decide, then ask again |
| A contract is to be passed on for signature and terms are not agreed with the provider (precondition 2) | `pt.not-ready.contract-terms-not-agreed` (*new*) | Nothing is passed on for signature | Agree the terms with the provider first |
| Agreed terms, or a draft, are to be treated as a signed contract | `pt.not-permitted.agreed-terms-are-not-a-signature` (*new*) | Nobody is bound; the provider is not a team vendor (guarantee 2) | Pass the contract on for signature |
| *Proposed.* Signature routing is to test the contract against the delegated signature limit and the limit has no value (precondition 3) | `bss.undecided.delegated-limit-values` | Nothing is signed on an assumed limit | Stop and raise the open question (question 4) |
| *Proposed.* A draft, the agreed contract or the build-or-buy position is to cross to or from a subdomain no context-map row links to Purchasing & outside services | `pt.undecided.vendor-contract-handover-not-agreed` (*new*) | Nothing crosses on an unrecorded link | Stop and raise the open question (questions 2 and 3) |
| The provider is a vendor every product depends on and its contract is to be held by the team | `pt.not-permitted.shared-vendor-stays-with-procurement` (existing) | The shared contract and the relationship stay with Procurement (guarantee 7) | Use the shared vendor under Procurement's contract, or choose another provider |
| The contract is returned unsigned, with reasons | `pt.declined.vendor-contract-returned-unsigned` | The provider is not a team vendor (guarantee 6) | Change the terms and pass the contract on again, or withdraw |
| The team or the provider withdraws before signature | `pt.withdrawn.outside-service-contracting-withdrawn` (*new*) | Nothing is signed; nobody is bound (guarantee 2) | Tell Contract support if a draft or a signature was asked for |
| A contract in preparation is looked for and none is recorded | `pt.not-found.outside-service-contract-not-found` (*new*) | Nothing is returned | Check whether a contract was asked for |

Failures of the drafting, the negotiation support and the signature are defined by the Business Support and Management contracts, not here.

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team` (Business Support's rule; honoured from the team's side): guarantees 2, 3 and 4.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: guarantee 3.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, point 2: the team contracts for itself, within its limits; the shared-vendor error.
- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 1; vendor selection guidance and the signed-off vendor check result are conditional inputs, never preconditions.
- Guarantees 6 to 8 rest on the steward survey decisions Finance 11 to 13 (Product Team, Decisions from review).

## Related capabilities

Edges within `bss:journey/contract-request-to-signature` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/outside-service-contracting` | triggers | `bss:capability/service-request-intake` | Stage 1: the journey's trigger is a Product Team asking for a contract; the team's request is what intake receives |
| `pt:capability/outside-service-contracting` | precedes | `bss:capability/contract-template-maintenance` | Stage 1 before stage 2. Mere order |
| `pt:capability/outside-service-contracting` | precedes | `bss:capability/purchase-requirements-definition` | Open: its basis (contract-request-to-signature stage 4) is gone; whether the edge stays is a graph change for the steward |
| `pt:capability/outside-service-contracting` | precedes | `pt:capability/product-purchasing` | Stage 5 before stage 6. Mere order; listed for the graph |
| `pt:capability/outside-service-contracting` | requires | `bss:capability/signature-routing` | The one delegated-limit check sits there; this capability calls it and keeps none of its own (conflict 10). Not in this journey's adjacent stages; listed for the graph |
| `pt:capability/outside-service-contracting` | precedes | `pt:capability/vendor-data-recovery` | In `pt:journey/team-vendor-exit`, stage 3 (contracting of the replacement) before stage 4. Mere order: the recovery does not need the replacement's contract; what the vendor's contract obliges on the return of data reaches Vendor data recovery from Contract support, not from here. Replaces `outside-service-contracting` `precedes` `customer-environment-and-data-migration` (open register 2, Q-063 option A, consented 10 December 2026; pt2-051). Not in this journey; listed for the graph |
| `pt:capability/outside-service-contracting` | precedes | `pt:capability/team-vendor-management` | The signature result comes here, and a provider becomes a team vendor only once the contract is signed (steward survey, Finance 12). Stages not adjacent in this journey; listed for the graph |
| `pt:capability/outside-service-contracting` | requires | `mgmt:capability/sanctions-and-export-screening` | A team's vendor is screened at selection on request to Compliance, and the step that relies on a Compliance result resting on a legal obligation waits for it (Management steward survey, Risk & Compliance 12). Listed for the graph |

Not reported: an edge to `pt:capability/opportunity-management` (same stage; it starts a customer contract, a different case, and no source shows either using the other); an edge to `bss:capability/contract-negotiation-support` (stage 5 names the Team purchasing coordinator but not this capability).

## Links

- Capability entry: [`../capabilities/outside-service-contracting.md`](../capabilities/outside-service-contracting.md)
- Specification: [`../specifications/outside-service-contracting.feature`](../specifications/outside-service-contracting.feature)
- Rules: [`contract-signature-by-delegated-authority-or-the-management-team`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`contracts-above-delegated-limits-signed-in-governance`](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md); [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md); [`procurement-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Who places a team's orders and manages its vendors?"; "What the team decides, and what is reserved".
- Cross-domain contracts it relies on: [`service-catalog-service-levels-to-purchasing-outside-services-service-catalog`](../../../business-support/knowledge-catalog/contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) and [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`](../../../business-support/knowledge-catalog/contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (Business Support's). None exists for a vendor contract between Contract support and this subdomain: no context-map row carries it, so none is written.

## Open questions

For the steward:

1. *Settled* (Legal 1; Service Management 7, Business Support): Contract support's signature routing holds the one limit check, which this capability calls; within the limit a Contract support role on Governance's list of signatories signs. Which role is on the list is a role question, parked. Confirmed by The Board on 9 December 2026 (conflict 10): the signer is a Contract support role on Governance's list of delegated signatories; this capability `requires` `bss:capability/signature-routing` for the check.

Parked:

2. **No context-map row carries a vendor contract request or draft between Contract support and Purchasing & outside services**, nor the build-or-buy position from the Technical Team. Needs agreement from `bss-legal`, `bss-service-management` and `tech-architecture-standards`.
3. **The route above the limits.** The context map carries "limits, contract signature, escalations" through Consensus decisions & escalation. Needs agreement from `pt-management` and `mgmt-strategy-governance`. Settled in part (pt3-031; R-31): above-limit contracts go to the Management Team, and the decision and signature result come back, on the row "Above-limit purchases for decision and signature".
4. **The delegated signature limit and the outside-buying limit have no published values.** Their rule is decided (third open register, P-31, The Board, 10 December 2026; status draft): outside buying is one purchase up to 10% of the team's approved yearly budget; signature is within that limit, for 12 months or less, on standard terms. The Management Team sets the upper dollar cap (K-18). The rule for the cap is decided (fourth open register, P-03 option A, The Board, 11 December 2026; draft): one purchase a team makes alone may not exceed the lower of P-31's 10% of the team's yearly budget and half of the board line in P-39 of the third open register (2.5% of the company's annual operating budget); the Management Team reviews it with each yearly budget. Its dollar value follows from the first operating budget, which is not set. Until the values are published in the service catalog, `bss.undecided.delegated-limit-values` stays cited; its owners decide when it retires. The accountable role for a contract or purchase above the limit is settled (R-31): the CEO decides, and the Corporate secretary records the exception and returns it to the team.
5. **Whether engaging a provider, or accepting agreed terms, is a collective decision**, and what follows when the commitment does not fit the budget.
6. **Personal data** in the deal facts and the contract where the provider or its signatory is a person; Data Management & Security has not reviewed the flags.
7. **Renewals, terminations and notices**: settled in part (R-37, The Board, 10 December 2026): the Team purchasing coordinator renews on unchanged terms within budget and limit; a renegotiation, an exit and the exit plan are the team's by consensus (Team vendor management; Team vendor exit planning). Settled (fourth open register, pt4-054, 11 December 2026): a renegotiated contract or signed amendment that changes price, term, scope or terms is checked against the limits again, as a new contract (precondition 5); The Board confirmed this as the rule (fifth open register, P-32 option A, 11 December 2026; draft). Settled (fifth open register, bss5-045, option A narrowed, consent): a termination or an assignment other than a sale's is routed as the contract it ends or transfers was routed; a termination that adds a payment or a release of claims beyond the contract's own terms is a settlement and goes to the Management Team; a notice on the existing terms is not measured again; a payment the act commits is measured as a purchase of its own. The rule is held in Signature routing (`bss:capability/signature-routing`, `bss-legal`'s guarantee next to 17), not restated here.
8. **No context-map row carries the signature result back** to Purchasing & outside services (Finance 12) from whichever subdomain signs within the limit (question 1). Listed for the context-map cartographer.
9. **Whether a team may also hold a separate contract of its own with a shared vendor** is not stated by Finance 13.
