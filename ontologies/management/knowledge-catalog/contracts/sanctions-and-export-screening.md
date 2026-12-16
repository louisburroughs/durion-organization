---
id: mgmt:catalog/contract/sanctions-and-export-screening
status: accepted
steward: mgmt:role/trade-compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/sanctions-and-export-screening
graph_nodes: [mgmt:capability/sanctions-and-export-screening]
sources:
  - mgmt:catalog/capability/sanctions-and-export-screening
  - mgmt:catalog/specification/sanctions-and-export-screening
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-023)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-055, P-11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
---

# Sanctions and export screening: capability contract

Promises whoever refers a party (a Product Team for a prospective customer, Procurement for a vendor) a screening result it can act on, and promises that what follows a match is decided by a person in Compliance and by nobody else. It states no law: the RAG holds no source on sanctions or export controls. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The party to be screened | The party's identity, as far as screening needs it. *Proposed:* Open: which facts (entry, open question 8) | Sales & customer contracts (Product Team) for a prospective customer; Procurement for a vendor (graph edges); a Product Team for its own vendor, on request at selection (steward survey Risk & Compliance 12; Product Teams to Compliance row) | *Proposed:* yes where the party is a person; flagged yes until decided. Held in Compliance | always |
| What the programme covers | Which restrictions are screened against, and which parties and transactions | Compliance (`mgmt:capability/trade-compliance-programme`). *Proposed:* Open: not recorded | no | always |
| The product's classification | How a Product Team has classified its own product | Product engineering (Product Team), through the programme | no | *Proposed:* Open (entry, open question 9) |
| *Proposed.* Customer billing records | Records screening may draw on (graph edge) | Revenue collection & billing operations. Open: no context-map row | yes; flagged until decided | Open |
| Advice on a match | Trade-compliance advice (Business Support glossary) | Regulatory & compliance advisory (Business Support Team). *Proposed:* Open: no context-map row | no | when the Trade compliance officer asks for it |
| The decision on a match | What follows the match: cleared or blocked | Trade compliance officer | yes, as the party | when the screening finds a match |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The screening result | That the party is cleared, or that a match awaits a decision | The one who referred the party: the Account executive (Product Team), the Corporate buyer, or the Product Team selecting its own vendor; and Contract drafting (Business Support, `bss:capability/contract-drafting`), which requires it before a contract with the party is drafted (steward survey Risk & Compliance 12), on the row "The party's screening result, for contract drafting" | yes, as the party |
| The decision on a match | That the party is cleared or blocked | The one who referred the party | yes, as the party |
| The screening record | That the party was screened, the result and any decision | Compliance | yes, as the party |

## Preconditions

1. A party has been referred for screening: a prospective customer by a Product Team (`pt:capability/customer-screening-referral`) or a vendor proposed in Procurement (entry, "Starts when"; scenarios "A prospective customer a Product Team refers is screened and cleared" and "A vendor proposed for the corporation is screened").
2. The trade-compliance programme says what is screened and against which restrictions (`mgmt:capability/trade-compliance-programme`; entry, open question 1). Not recorded today, so the capability stops on `mgmt.undecided.screening-scope-not-defined`.
3. Before a party with a match is recorded as cleared or blocked: the Trade compliance officer has decided what follows the match (scenario "What follows a match is decided by a person in Compliance").

## Guarantees

1. A referred party is screened against the restrictions the programme covers, and the one who referred it has the result to act on ("A prospective customer a Product Team refers is screened and cleared"; "A vendor proposed for the corporation is screened").
2. A party with no match is recorded as cleared (same scenarios).
3. A match is never decided by the screening alone: until a decision is made the party is neither cleared nor blocked, and the one who referred it is told that a match awaits a decision ("A match is never decided by the screening alone").
4. What follows a match is decided by the Trade compliance officer, and the party is then recorded as cleared or blocked ("What follows a match is decided by a person in Compliance").
5. The screening result is decided only in Compliance. Advice informs the decision and does not replace it; no Product Team and no adviser decides it; and this capability classifies no product ("The screening result is decided only in Compliance").
6. Every screening and every decision on a match is recorded (journey outcome, "the decision recorded"; scenario "What follows a match is decided by a person in Compliance").
7. The screening result rests on a legal obligation, so the step that relies on it waits for it: no contract with the party is drafted before its result, and a team's own vendor is screened at selection, on the team's request to Compliance, before it is chosen ("A contract is not drafted before the party's screening result"; "A team's vendor is screened at selection on request"; steward survey Risk & Compliance 12). This is a legal constraint, not a routine approval gate. Before a team signs its own vendor contract inside its limits, a Compliance screening result is on record (third open register, P-11).
8. For a prospective customer, the screening result is a condition of signing and of activation, not of negotiation: negotiation may go on while a match awaits a decision; no contract is signed and no subscription activated before the party is cleared; a blocked result binds and closes the opportunity; Sales & customer contracts receives the result; and a self-service sign-up waits for a clear result before billing ("A pending match lets negotiation go on and signing waits for the result", "A blocked result closes the opportunity"; steward survey, Product Team, Go-to-Market 2). Drafting still waits for the result (guarantee 7).
9. The message a blocked prospect is given is one fixed message, approved once by Compliance with Business Support's Legal advising: Durion cannot go ahead with the sale, with no reason, no screening detail and no result. Questions are referred to Compliance and Sales & customer contracts answers none of them. The wording is not fixed here, because what may be disclosed to a blocked party needs outside evidence ("A blocked prospect is given one fixed message"; open register, pt-023).
10. A counterparty in a financing or a corporate transaction is screened here, not in the diligence findings of Due diligence support (third open register, mgmt3-055).

## Error behaviour

All codes are new in this run and are reported for `errors.md`, except where marked.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The referral does not identify the party well enough to screen | `mgmt.not-ready.party-to-screen-not-identified` | Nothing is screened and nothing is recorded as a result. *Proposed shape:* no scenario covers it | Completes the referral and refers again |
| *Proposed.* The programme has not said what is screened, or against which restrictions | `mgmt.undecided.screening-scope-not-defined` | No party is recorded as cleared on an assumed list | Stops and raises the open question (entry, open question 1) |
| A result is asked for, or relied on, while a match awaits a decision | `mgmt.not-ready.screening-match-not-decided` | The party is neither cleared nor blocked (guarantee 3) | Waits for the Trade compliance officer's decision |
| The decision on a match is that the party is blocked | `mgmt.declined.party-blocked-on-screening` | The decision is recorded (guarantee 6); for a prospective customer it binds and closes the opportunity (guarantee 8) | Closes the opportunity. For a vendor, what it obliges is open (entry, open question 2) |
| A contract is to be signed, or a subscription activated or billed, while a match awaits a decision | `mgmt.not-ready.screening-match-not-decided` | Nothing is signed, activated or billed; negotiation may go on (guarantee 8) | Waits for the Trade compliance officer's decision |
| Someone other than the Trade compliance officer puts forward a decision on a match | `mgmt.not-permitted.screening-decided-outside-compliance` | Nothing is recorded as a decision (guarantee 5) | Takes the match to the Trade compliance officer |
| *Proposed.* It must be known what follows a true match beyond the decision (a report, a licence application), or what happens to a live subscription | `mgmt.undecided.action-after-screening-match` | Nothing is assumed | Stops and raises the open question (entry, open questions 3 and 4) |
| *Proposed.* A screening list changes and existing parties are to be rescreened | `mgmt.undecided.rescreening-on-list-change` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A party arrives by a route no context map records (a vendor from Procurement, a self-service sign-up, billing records). A team's own vendor arrives on the Product Teams to Compliance row (steward survey Risk & Compliance 12) | `mgmt.undecided.screening-handover-not-agreed` | Open | Stops and raises the open question (entry, open questions 5 and 7) |
| A contract is to be drafted, or a vendor chosen, before the party's screening result | `mgmt.not-ready.screening-match-not-decided` | Nothing is cleared; the step that relies on the result waits (guarantee 7) | Waits for the result, or refers the party for screening. A code for a party not yet referred is listed in the steward-survey knock-on notes |

## Rules enforced

- `mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance`: precondition 2, guarantee 5 and the not-permitted error.
- Decided scenarios "What follows a match is decided by a person in Compliance" and "A match is never decided by the screening alone": precondition 3, guarantees 3 and 4. Not a catalog rule.
- No external constraint is enforced: no law on sanctions or export controls is in the RAG.

## Related capabilities

Only edges to capabilities of `pt:journey/lead-to-signed-contract`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Sanctions and export screening | requires | Customer screening referral (`pt:capability/customer-screening-referral`) | For a prospective customer, precondition 1 holds only because the team referred the party (journey, stage 2; graph description of the referral) |
| Sanctions and export screening | precedes | Customer terms negotiation (`pt:capability/customer-terms-negotiation`) | Stage 2 before stage 3; the referral is made "before terms are agreed". Not `requires`: negotiation may go on while a match is pending (guarantee 8; steward survey, Product Team, Go-to-Market 2). The result is a condition of signing and of activation; which Product Team capabilities sign and activate is for their contracts to say |

No edge is reported to `bss:capability/trade-compliance-advice` (same stage): no source says whether advice comes before, with or after the screening, and it is asked for only on a match.

## Links

- Capability entry: [`../capabilities/sanctions-and-export-screening.md`](../capabilities/sanctions-and-export-screening.md)
- Specification: [`../specifications/sanctions-and-export-screening.feature`](../specifications/sanctions-and-export-screening.feature)
- Rules: [`../policies/trade-compliance-programme-and-screening-sit-in-compliance.md`](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)
- Decisions: Management domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"
- Cross-domain contracts it relies on: [`compliance-to-sales-customer-contracts-trade-screening`](compliance-to-sales-customer-contracts-trade-screening.md) (draft; on the row Compliance to Sales & customer contracts, Q-032, second confirmation cycle), which replaces the retired [`compliance-to-product-engineering-trade-compliance-programme-and-screening`](compliance-to-product-engineering-trade-compliance-programme-and-screening.md).

## Open questions

1. What the programme covers (entry, open question 1); until then precondition 2 cannot hold.
2. *Decided for a prospective customer (steward survey, Product Team, Go-to-Market 2):* negotiation does not wait; signing and activation do; a blocked result closes the opportunity (guarantee 8), so the edge to customer terms negotiation stays `precedes`. *Decided 9 December 2026 (open register, pt-023):* the prospect is told one fixed message (guarantee 9). Still open: what "blocked" obliges for a vendor, and the wording of the message (an evidence question).
3. What follows a true match, rescreening and live subscriptions (entry, open questions 3 and 4).
4. The Product Team end of the context-map row (cross-domain contract, open question 1).
5. The routes with no context-map row: vendors from Procurement, billing records, advice on a match, self-service sign-ups (entry, open questions 5, 7 and 10). *Decided (steward survey Risk & Compliance 12):* a team's own vendor is screened at selection on the team's request to Compliance, and contract drafting requires the party's result (guarantee 7). The decision supports `requires` edges from `bss:capability/contract-drafting` and `pt:capability/outside-service-contracting` to this capability (steward-survey knock-on notes).
6. Personal data in a screening record (entry, open question 8).
