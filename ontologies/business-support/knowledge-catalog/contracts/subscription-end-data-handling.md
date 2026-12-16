---
id: bss:catalog/contract/subscription-end-data-handling
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/subscription-end-data-handling
graph_nodes: [bss:capability/subscription-end-data-handling]
sources:
  - bss:catalog/capability/subscription-end-data-handling
  - bss:catalog/specification/subscription-end-data-handling
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - bss:catalog/contract/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding
  - bss:catalog/contract/contract-ending-and-transfer-support
  - pt:catalog/contract/product-retirement-execution
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)
---

# Subscription-end data handling: capability contract

Promises the Product Team that carries out an off-boarding, and Contract support whose off-boarding process the rules feed, that the data rules say for each identified kind of customer data whether it is returned, kept as a company record or deleted, that no rule is supplied before the Records manager has approved it, and that supplying the rules handles no data and approves nothing. Written for one journey: deciding the succession, transfer or retirement of a product (`mgmt:journey/product-succession-or-retirement`, stage 3). It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product whose customers are to be off-boarded | Which product, and that the Management Team has decided to retire it | Product portfolio management (Management Team). Open: no context-map row carries the decision here (open question 1) | no | always, for this journey |
| The customer data in scope | Which kinds of customer data the product holds, and where they are held. Kinds, never the data | Data steward (graph: "Identification of the customer data in scope"); within the domain, Data governance & stewardship. Open: how the Product Team's knowledge of what its product holds comes in (open question 1) | no; a kind of data can be personal data, and the list says so without holding any | always |
| The published retention periods | How long each kind of record in scope is kept | Records management & retention (`bss:capability/retention-schedule-management`) | no | always. None is published yet |
| The privacy requirements for return and deletion of personal data | What the return and deletion of personal data must meet | Privacy & data protection (graph edge; context map, section 1, "retention rules") | no | when a kind of customer data is personal data. None is published yet |
| *Proposed.* The data-return and deletion terms the customer contract carries | What the customer contracts provide for the customer's data at their ending | Contract support (graph edge). Open: no context-map row carries them (open question 1) | Open: yes where a contract names a person | Open (open question 3) |
| The legal holds in force | Whether a hold covers customer data of a kind in scope | Records management & retention (`bss:capability/legal-hold-handling`) | Open: yes where a hold's scope names a person | always |
| *Proposed.* The Records manager's approval | That the Records manager approved the drafted data rules, or did not | Records manager | no | before any rule is supplied |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted data rules | For each kind of customer data in scope: returned, kept as a company record or deleted | Records manager | no |
| The approved data rules | The same, approved | Customer success & accounts (Product Team), by the context-map row "Data rules for customer off-boarding (what is returned, kept or deleted)". Contract support, to carry inside the off-boarding process it supplies, with the privacy check, to Automation & agent tooling (Data Management & Security 15); no context-map row carries them to Contract support yet. Open for Product succession & continuity (open question 1) | no |
| *Proposed.* The record of the approval | That the Records manager approved the data rules, and which | Held in Records management & retention | no |

No customer data enters or leaves this capability; it stays with whoever holds it. This file names kinds of fact only and holds no personal data.

## Preconditions

1. The product is named, and for this journey the Management Team has decided to retire it (`mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`; scenario "Data rules are supplied only once the Records manager has approved them", Given). Open for a succession or a transfer (open question 2).
2. *Proposed.* The kinds of customer data the product holds have been identified (scenario "The data rules say what is returned, what is kept and what is deleted", Given; graph, Data steward).
3. *Proposed.* To supply the data rules: the Records manager has approved them (scenario "Data rules are supplied only once the Records manager has approved them").

## Guarantees

1. *Proposed.* No data rule is supplied before the Records manager has approved it ("Data rules are supplied only once the Records manager has approved them").
2. *Proposed.* The approved data rules say, for each identified kind of customer data, whether it is returned to the customer, kept as a company record or deleted ("The data rules say what is returned, what is kept and what is deleted"). That no identified kind is left without a rule is *Proposed* shape.
3. No customer data is returned, kept or deleted here: the Product Team that holds the data carries the rules out ("The data is returned, kept or deleted where it is held"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
4. The data rules lift no legal hold and shorten no published retention period: data a hold covers is kept while the hold applies ("Customer data under a legal hold is not to be deleted").
5. Supplying the data rules approves and refuses nothing: the decision on the product stays the Management Team's, and the off-boarding stays the Product Team's ("Supplying the data rules approves nothing").
6. *Proposed.* No retention period and no privacy requirement is assumed: a rule that needs one that is not published is not drafted on a guess (entry, Exceptions; *Proposed* shape, no scenario covers it).
7. *Proposed.* The approved data rules and the record of their approval can be read afterwards (Outputs; *Proposed* shape, no scenario covers it).
8. The data rules are drafted in parallel with the off-boarding process; only the process's data steps wait for the approved rules ("The data rules and the off-boarding process are drafted in parallel"; Data Management & Security 15).
9. The approved rules and the privacy check reach Automation & agent tooling inside the process Contract support supplies, not by a separate hand-over from Records management & retention (same scenario; Data Management & Security 15).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Data rules are to be drafted and the kinds of customer data the product holds have not been identified | `bss.not-found.customer-data-in-scope-not-identified` | Nothing is drafted on an assumed list (precondition 2) | Has the customer data identified, with the Data steward |
| *Proposed.* Data rules are relied on and the Records manager has not yet approved them | `bss.not-ready.off-boarding-data-rules-not-approved` | No rule is supplied (guarantee 1) | Waits for the approval |
| *Proposed.* The Records manager does not accept the drafted data rules | `bss.declined.off-boarding-data-rules-not-accepted` | The draft does not stand; rules already approved stay as they are | Changes the draft and proposes it again |
| *Proposed.* Data rules are asked for and none is approved for the product | `bss.not-found.no-off-boarding-data-rules-published` | Nothing is stated as a rule | Asks Records management & retention for the rules to be drafted |
| *Proposed.* A rule needs a retention period and none is published for the kind of record | `bss.not-found.no-retention-period-published` | No period is assumed (guarantee 6) | Asks for a period to be set (Retention schedule management) |
| *Proposed.* A rule needs a privacy requirement for return or deletion and none is published | `bss.not-found.no-privacy-requirement-published` | No requirement is assumed (guarantee 6) | Raises it with Privacy & data protection |
| This capability is asked to return, keep or delete customer data | `bss.declined.customer-data-handled-by-its-holder` | No customer data is touched (guarantee 3) | The Product Team that holds the data carries the rules out |
| This capability is asked to approve or refuse a retirement or an off-boarding | `bss.declined.data-rules-approve-nothing` | Nothing is approved or refused (guarantee 5) | Takes the decision where it sits: the Management Team for the product, the Product Team for the off-boarding |
| *Proposed.* The customer contract's data-return or deletion terms and a data rule differ | `bss.undecided.data-rule-against-contract-term` | Neither is set aside on an assumption | Stops and raises the open question (open question 3) |
| *Proposed.* Data rules are asked for a product that is succeeded or transferred, not retired | `bss.undecided.customer-data-on-succession-or-transfer` | No rule for a retirement is applied to it | Stops and raises the open question (open question 2) |
| *Proposed.* The decision, the customer data in scope, the contract terms or the data rules are to pass to or from a subdomain no context-map row links to Records management & retention for it | `bss.undecided.off-boarding-data-rules-handover-message` | Nothing is reported as handed over on an unrecorded link | Stops and raises the open question (open question 1) |
| *Proposed.* Evidence of return, keeping or deletion is asked for or offered | `bss.undecided.off-boarding-data-evidence` | No evidence is stated as held or checked | Stops and raises the open question (open question 4) |
| *Proposed.* A rule says data is kept as a company record and the product that holds it is to be switched off | `bss.undecided.kept-records-of-a-retired-system` | The data is not deleted on the ground that the product is retired | Stops and raises the open question (open question 5) |

`bss.declined.records-under-legal-hold` and `pt.declined.customer-data-under-legal-hold` (existing) are raised by the capabilities that hold and delete the data, not here.

## Rules enforced

- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantees 3 and 4.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: the privacy requirements are an input, not restated; guarantee 6.
- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: precondition 1; guarantee 5.
- Context-map design rule (interfaces to Product Teams are never routine approval gates): guarantee 5.
- The graph's mode (AI-led and human-approved, candidate): precondition 3; guarantee 1.
- No external constraint is enforced: no law on the return or deletion of customer data is in the RAG.

## Related capabilities

Edges to capabilities of `mgmt:journey/product-succession-or-retirement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/product-succession-and-retirement` | precedes | `bss:capability/subscription-end-data-handling` | Stage 2 before stage 3. Not `requires`: no context-map row carries the decision here, and the rules can be drafted when the off-boarding process is developed |
| `bss:capability/subscription-end-data-handling` | parallel_with | `bss:capability/contract-ending-and-transfer-support` | Both are used at stage 3; no source orders them |
| `pt:capability/product-retirement-execution` | requires | `bss:capability/subscription-end-data-handling` | Its precondition 3 ("the data rules are available") holds only because the rules were supplied (`pt:catalog/contract/product-retirement-execution`) |
| `pt:capability/customer-off-boarding` | requires | `bss:capability/subscription-end-data-handling` | The off-boarding applies the approved data rules, carried into Customer success & accounts by the context-map row. Replaces the earlier `precedes` edge (Decided by The Board, 13 December 2026 (contract-table review, G1-083)) |

No edge is reported to `pt:capability/product-handover`: what applies to customer data on a transfer is open (open question 2).

## Links

- Capability entry: [`../capabilities/subscription-end-data-handling.md`](../capabilities/subscription-end-data-handling.md)
- Specification: [`../specifications/subscription-end-data-handling.feature`](../specifications/subscription-end-data-handling.feature)
- Rules: [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md); [`../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)
- Decisions: Business Support domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?", "Which subdomains hold customer off-boarding in each team?" and "How far do legal holds and the retention schedule reach?"; Business Support decisions from the steward survey, Data Management & Security 15 (7 December 2026; needs agreement from `bss-legal` and `tech-ai-agent-engineering`).
- Cross-domain contracts it relies on: [`records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding.md`](records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding.md) (draft, written with this contract).

## Open questions

1. Hand-overs with no context-map row: the retirement decision in; the customer data in scope in from the Product Team; the contract's data terms in from Contract support, and the data rules out to it (which then carries them to Automation & agent tooling, Data Management & Security 15); the data rules out to Product succession & continuity; evidence back (entry, open question 5). Reported, not invented.
2. What applies to customer data on a succession or a transfer (entry, open question 2), and whether the check at stage 3 can send the decision back (entry, open question 1).
3. Which prevails where a customer contract and a data rule differ, and whether the contract terms are needed before the rules are approved (entry, open question 4). Needs agreement from `bss-legal`.
4. What evidence is kept, by whom, and whether it is checked (entry, open question 6).
5. Which customer data is "kept as a company record" and where it is held once the product is switched off (entry, open question 7).
6. What the data rules contain, and whether they are written once or per product (entry, open question 3).
7. What the law requires, in the US (federal and the states involved, not listed) and in Canada: no source in the RAG (entry, open question 8).
8. Whether more than the Records manager's approval is needed, for example the Privacy officer's for rules on personal data, is not recorded.
