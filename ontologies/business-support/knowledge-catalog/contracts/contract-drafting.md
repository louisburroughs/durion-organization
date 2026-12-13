---
id: bss:catalog/contract/contract-drafting
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/contract-drafting
graph_nodes: [bss:capability/contract-drafting]
sources: [bss:catalog/capability/contract-drafting, bss:catalog/specification/contract-drafting, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 5)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 19)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 8)", "ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-119)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 14)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-14, R-10, C-02)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-043)"]
---

# Contract drafting: capability contract

Promises a team that asks for a contract for a deal, partnership or purchase a draft, drafted by the third-party expert service on the deal facts the team gave and handed over only after the Contract counsel has approved it; and promises the team that the deal stays its own and that a draft binds nobody. It sits in Contract support. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The contract request and the deal facts | What the contract is for, with whom, and the commercial terms the team wants | The team that asks: Sales & customer contracts (Product Team; row "contract drafts for deals"), Procurement (Management Team; row "Contract drafting for vendors every product depends on"), Technology research & experiments (Technical Team) for a research agreement, drafted as a partner contract and signed through Signature routing like any other (Q-084; third open register, bss3-038); the Technology researcher (`tech:role/technology-researcher`, contributing) gives the Contract counsel the research question, the partner and what would be shared (The Board, R-10, 11 December 2026). In `mgmt:journey/product-sale-or-spin-off`: Open (open questions 1 and 2) | Open: yes where the counterparty or a named signatory is a person (entry, open question 7) | always |
| The regulatory terms | The terms the contract must carry | Regulatory & compliance advisory (context map, section 1, "regulatory terms") | no | when the contract must carry them |
| The purchase requirements | What the team requires of the purchase, as it brings them with its contract request; not redefined at drafting | The team that asks, with its contract request (Legal 5); not directly from Sourcing & purchasing advice | no | for a vendor contract |
| The agreed terms | The terms agreed in negotiation, for the final draft | The team that asked, from negotiation (`bss:capability/contract-negotiation-support`; Legal 5) | Open, as above | for a final draft |
| The adopted security and privacy terms | The terms the team adopted from the results of the security and privacy checks, which reach drafting as recommended terms | The team that asks, from the checks' results (Security policy & risk; Privacy & data protection; Data Management & Security 12) | no | where the team adopted such terms |
| The party's screening result | That Compliance's screening of the counterparty is on record | Compliance (Management Team; `mgmt:capability/sanctions-and-export-screening`; Risk & Compliance 12) | Open: yes where the counterparty is a person | always, as Compliance's programme sets (Legal 2) |
| A standard template | An approved template or clause to start from | Contract support (`bss:capability/contract-template-maintenance`) | no | never required (Legal 4) |
| The outside service's drafted contract | The contract as drafted, in the service's own terms | External party: the third-party expert service | Open, as above | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafting instruction | The deal facts and the terms to carry, as needed for the drafting | External party: the third-party expert service | Open (entry, open question 7) |
| The approved draft contract | A draft, not signed, in Durion's terms | The team that asked (the same subdomains as the request) | Open, as above |
| The IP clauses | The clauses of the draft that decide who owns intellectual property | Intellectual property support (context map, section 1, "IP clauses") | no |
| The record of the Contract counsel's approval | That the Contract counsel approved the draft before it was handed over | Contract support | no |
| Count of deal requests | How many deal requests a team made in the period: a count only, one per team per period | Service usage & demand reporting (Business Support; context map, "count of deal requests per team per period"; bss4-058) | no |

## Preconditions

1. A team has asked for a contract and has given the deal facts (entry, "Starts when"; scenario "A team receives a draft contract for its deal"). The request is the team's; nothing obliges a team to ask.
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
3. Before a draft is handed over: the Contract counsel has approved it (scenario "A draft reaches the team only after the Contract counsel has approved it").
4. Where the contract must carry regulatory terms: Regulatory & compliance advisory has supplied them (scenario "A draft carries the regulatory terms and makes the IP clauses known").
5. No standard template is a precondition: a draft may start from one or without one (Legal 4; scenario "A contract is drafted where no standard template fits").
6. For a final draft: the team has brought the terms agreed in negotiation (Legal 5; scenario "The final draft follows negotiation").
7. The party's screening result from Compliance is on record before drafting; where it is not, drafting waits (Risk & Compliance 12; scenario "Drafting waits for the party's screening result").

## Guarantees

1. The team that asked receives a draft contract whose commercial terms are those it gave (scenario "A team receives a draft contract for its deal").
2. The draft is the one the third-party expert service drafted, and nothing is handed over until the Contract counsel has approved it (scenario "A draft reaches the team only after the Contract counsel has approved it").
3. A draft binds nobody, and this capability never signs: a contract is signed only under delegated authority within the limits or by the Management Team above them (scenario "A draft binds nobody").
4. The draft carries the regulatory terms supplied, and the clauses that decide who owns intellectual property are made known to Intellectual property support (scenario "A draft carries the regulatory terms and makes the IP clauses known").
5. A contract with a vendor every product depends on is drafted for Procurement, and the contract and the relationship stay with Procurement (scenario "The contract with a vendor every product depends on is drafted for Procurement").
6. It decides nothing about the deal: whether to enter it, with whom and on what commercial terms stays with the team that asked (entry, Exceptions; no scenario of its own).
7. Drafting and negotiation alternate: a first draft is handed over before negotiation, and a final draft on the agreed terms after it (Legal 5; scenario "The final draft follows negotiation").
8. Purchase requirements are taken as the team brought them with its contract request and are not redefined at drafting (Legal 5; scenario "Purchase requirements reach drafting only with the team's request").
9. For a vendor every product depends on, the draft goes to Procurement, which holds and files the one contract; until Procurement publishes its rule for what counts as shared, the draft goes to the requesting team, which files the contract (Legal other 19; scenario "The contract with a vendor every product depends on is drafted for Procurement").
10. The draft carries the security and privacy terms the team adopted from the checks' recommended terms; drafting does not choose which recommended terms to adopt (Data Management & Security 12; scenario "A draft carries the security and privacy terms the team adopted").
11. At stage 4 of `bss:journey/vendor-dependency-preparation`, exit and data-return terms are drafted here beside Renewal and exit advice (Vendor management advice), not with Data loss recovery support (Procurement Advisory 8; no scenario of its own).
12. Financing documents are not drafted here: financing counsel, instructed by the named Finance & Investor Relations subdomain, drafts them, and Legal advises on request without instructing (open register bss-119; no scenario of its own).
13. A research agreement drafted here settles, in writing, eight points: (1) the parties and the research scope; (2) background IP: each side keeps what it brings; (3) results: who owns what each side creates, and any licence to the other side, with Durion's share recorded by Intellectual property support and any assignment approved by the Management Team; (4) data sharing: no customer or personal data is shared unless the privacy check is on record (as P-78); (5) publication, and how long Durion has to review results first; (6) confidentiality; (7) term, ending, and return or deletion of shared data; (8) governing law. Which US state's law governs is not chosen here: it stays an open question for each agreement (E-02 parks state law) (The Board, P-14, bss4-068, fourth open register, 11 December 2026; draft; scenario "A research agreement settles the eight points"). A research agreement involves no purchase and goes to the Management Team for signature (C-02; Signature routing guarantee 15).
14. Once per team per period, Service usage & demand reporting receives one fact: the count of deal requests the team made, counted from the drafting instructions recorded here. It never carries deal terms, customer names, values or the request's wording, and the deal request itself still comes straight to Contract support (fourth open register, bss4-058 A; fifth open register, bss5-043, 11 December 2026; draft; no scenario of its own).

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The deal facts are not given clearly enough to instruct the outside service | `bss.not-ready.contract-deal-facts-not-given` (*new*) | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | Gives the deal facts, then asks again |
| A draft is asked for and the Contract counsel has approved none | `bss.not-ready.contract-draft-not-approved` (*new*) | Nothing has been handed to the team (guarantee 2) | Waits; asks the Contract counsel |
| The Contract counsel does not accept the draft | `bss.declined.contract-draft-not-accepted` (*new*) | The draft does not stand and is not handed over. Open: what happens next | The Contract counsel has it drafted again or goes back to the service |
| A draft is to be treated as signed, or this capability is asked to sign | `bss.not-permitted.signing-outside-signature-authority` (*new*) | Nobody is bound (guarantee 3) | Takes the final contract to the check against the delegated signature limits |
| The outside service does not deliver the draft | `bss.provider-unavailable.legal-expert-service-not-delivered` | Nothing is handed over, and no draft is written in its place (guarantee 2). Open: what happens next | Open (entry, open question 9) |
| The request is for financing documents | `bss.declined.financing-documents-not-handled-in-contract-support` (renamed on 10 December 2026 from `bss.declined.financing-documents-not-drafted-in-contract-support` so that the name covers drafting and negotiation support, second open register confirmation 14; that code replaced `bss.undecided.transaction-contract-support-scope`, retired by bss-119) | Nothing is drafted here (guarantee 12) | Takes the need to the named instructing subdomain of Finance & Investor Relations, which instructs financing counsel; Legal advises it on request |
| The draft is to pass to a subdomain no context-map row links to Contract support for it | `bss.undecided.contract-support-handover-message` (*new*) | Open | Stops and raises the open question (entry, open questions 2 and 3) |
| The party's screening result is not on record | Code needed: see the survey knock-on notes for `bss-legal`, Pass 2 (proposed *not-ready* class) | Nothing is drafted (precondition 7) | Asks Compliance for the screening, then asks again |
| The instruction would carry a person's identity to the outside service | `bss.undecided.personal-data-to-legal-expert-service` (*new*) | Nothing that identifies a person is handed over on an assumption | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantee 2 and the provider-unavailable error.
- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 3 and the not-permitted error.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 5.
- Context map, design principles ("Product Teams are customers"; "Enable, don't gate"): guarantee 6. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/product-sale-or-spin-off`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/ip-assignment-preparation` | precedes | `bss:capability/contract-drafting` | Stage 2 before stage 3. Order only, and questioned (the IP clauses of a draft are an input to the assignment) |
| `bss:capability/contract-drafting` | precedes | `mgmt:capability/above-limit-contract-signature` | Stage 3 before stage 4, "Board approval and signature". Not reported as `requires` from this side: that capability's contract is being written in the same run |
| `bss:capability/contract-drafting` | requires | `mgmt:capability/sanctions-and-export-screening` | Steward survey Risk & Compliance 12: contract drafting requires the party's screening result. Applies in every journey that drafts, not only the one above |
| `bss:capability/contract-negotiation-support` | precedes | `bss:capability/contract-drafting` | Steward survey Legal 5: drafting and negotiation alternate (first draft before negotiation, final draft after it); the graph records the order to the final draft |

No edge is reported to `bss:capability/contract-ending-and-transfer-support`, which shares stage 3. Legal 5 settles the order with negotiation: drafting and negotiation alternate, so neither simply precedes the other; the graph change this needs is in the survey knock-on notes for `bss-legal`.

Edges the graph does not yet hold, after pass 2 of the survey knock-on: at stage 4 of `bss:journey/vendor-dependency-preparation` it sits beside `bss:capability/renewal-and-exit-advice` rather than `bss:capability/data-loss-recovery-support` (Procurement Advisory 8).

## Links

- Capability entry: [`../capabilities/contract-drafting.md`](../capabilities/contract-drafting.md)
- Specification: [`../specifications/contract-drafting.feature`](../specifications/contract-drafting.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md); [`../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)
- Decisions: Business Support domain map, Scope decisions, "Contract signature"; Decisions from review, "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md`](contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md); [`contract-support-to-procurement-contract-drafting-for-shared-vendors.md`](contract-support-to-procurement-contract-drafting-for-shared-vendors.md) (both written with this contract). Not written: "vendor contracts" between Sourcing & purchasing advice and Contract support (both ways, a partnership; neither side alone owns what is exposed).

## Open questions

1. Whether this capability covers the transaction contracts of a product's sale or spin-off (entry, open question 1). Until it is settled, the sale journey's use of it rests on the stage alone. Financing documents are closed by bss-119 (guarantee 12); the sale half has no error code now.
2. Requests arrive from domains with no row for them: Product portfolio management or Governance for a sale, the Product Team's Purchasing & outside services, and other Business Support domains (People Enablement's recruiting-partner engagement hands a drafting request over).
3. Whether the third-party expert service is the context map's "External law firms" party.
4. *Closed by Legal 5:* drafting and negotiation alternate (guarantee 7).
5. What the Contract counsel's approval covers (entry, open question 6); guarantee 2 says only that it comes first.
6. Personal data in a draft and what may go to the outside service (entry, open question 7).
7. What happens when the service cannot deliver, the draft is not accepted, or the request is withdrawn.
