---
id: bss:catalog/contract/off-boarding-process-development
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/off-boarding-process-development
graph_nodes: [bss:capability/off-boarding-process-development]
sources: [bss:catalog/capability/off-boarding-process-development, bss:catalog/specification/off-boarding-process-development, pt:catalog/policy/team-carries-out-customer-off-boarding, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, bss:catalog/contract/subscription-end-data-handling, bss:catalog/contract/contract-obligation-advice, pt:catalog/contract/customer-off-boarding, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 13)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)"]
---

# Off-boarding process development: capability contract

Promises Product Teams a current customer off-boarding process to carry out, and Automation & agent tooling the process its tools automate; and promises both that the process sets no data rule of its own, gives no legal judgement, and carries out and approves no off-boarding. It sits in Contract support. It states no law, and the content of the process is not in the repository.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ground for developing or revising | That a standard process is needed, or that contract terms, the data rules or feedback call for a change | Contract support. Open: how a change elsewhere is made known here (open question 1) | no | always |
| What customer contracts provide for their ending | The ending terms of the signed customer contracts the process follows; kinds of term, not one customer's contract | Sales & customer contracts (Product Team; graph: "the register of signed customer contracts whose ending terms the process follows"). Open: no context-map row carries it (open question 1) | Open: yes where a contract reviewed names a person | always |
| Advice on what a contract obliges at its ending | The approved written advice on a question met in the design | Contract support ([contract obligation advice](contract-obligation-advice.md)) | Open, as above | when the design raises such a question |
| The legal constraints on the ending of a subscription | Which constraints apply, as explained from the third-party expert service | Regulatory & compliance advisory (context map, section 1: "regulatory terms"; graph, Regulatory advisor) | no | when the design raises such a question. None is written |
| The approved data rules | For each kind of customer data: returned, kept as a company record or deleted | Records management & retention ([subscription-end data handling](subscription-end-data-handling.md)). Open: no context-map row carries them to Contract support (open question 1) | no: kinds of data, never the data | for the process's data steps only; the rest is drafted in parallel (Data Management & Security 15). None is written yet |
| The privacy check | The result of Privacy & data protection's check on the process's data steps | Privacy & data protection (Data Management & Security 15) | no | for the process's data steps |
| Feedback from teams that carried the process out | How the process works in use | Customer success & accounts (Product Team; graph). Open: the context-map row runs out to the team only (open question 1) | Open: yes where the feedback names a customer or a person | when a revision rests on it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted process | The steps of the off-boarding process, as drafted or as revised | Contract counsel | no |
| The published off-boarding process | The current process a Product Team carries out when a customer's subscription ends | Customer success & accounts (Product Team), by the context-map row "The customer off-boarding process the team carries out" ([cross-domain contract](contract-support-to-customer-success-accounts-customer-off-boarding-process.md)). Open for DevOps and Pricing & subscriptions: the graph names each and no row carries it there | no |
| The process the tools automate | The same current process, for those who build the tools, carrying the approved data rules and the privacy check inside it (Data Management & Security 15) | Automation & agent tooling (Technical Team), by the context-map row "The customer off-boarding process the tools automate" ([cross-domain contract](contract-support-to-automation-agent-tooling-customer-off-boarding-process.md)) | no |
| *Proposed.* The record of publication | Which process is current, and that a person holding the Contract counsel role published it | Contract support | no |

No customer's contract and no customer data leaves this capability. This file names kinds of fact only and holds no personal data.

## Preconditions

1. There is a ground to develop or revise the process: a standard process is needed, or contract terms, the data rules or feedback from teams call for a change (`bss:journey/customer-off-boarding-process-development`, trigger; scenarios "A current off-boarding process is published to Product Teams and is available for automation" and "A revised process replaces the published one for everyone who uses it").
2. What customer contracts provide for their ending has been reviewed (same journey, stage 1; first scenario, Given).
3. For the process's data steps only: Records management & retention has supplied the approved data rules (`bss:catalog/contract/subscription-end-data-handling`, guarantee 1; scenario "The process takes its data rules from Records management & retention and sets none itself"). The process and the data rules are drafted in parallel, and the rest of the process does not wait for them (Data Management & Security 15; scenario "Only the data steps wait for approved data rules").
4. To publish: a person holding the Contract counsel role has led the design and publishes it (graph, mode reason; first scenario).

## Guarantees

1. Product Teams have the current off-boarding process to carry out, and Automation & agent tooling has the process the tools automate ("A current off-boarding process is published to Product Teams and is available for automation").
2. What the process says is returned, kept or deleted is what the approved data rules say; no data rule is set in Contract support, no published retention period is shortened and no legal hold is lifted ("The process takes its data rules from Records management & retention and sets none itself").
3. Developing the process carries out nothing: no subscription is ended, no environment closed and no customer data handled here; and no off-boarding is approved or refused ("Developing the process carries out and approves no off-boarding").
4. The design gives no legal judgement: a question of what a contract obliges or which legal constraint applies is put to the third-party expert service ("A legal question met while designing the process goes to the third-party expert service").
5. A revised process, once published, is the current one for Product Teams and for Automation & agent tooling ("A revised process replaces the published one for everyone who uses it"). It promises nothing about an off-boarding already under way (open question 6).
6. Nothing drafted with AI help is published except by a person holding the Contract counsel role (graph, mode reason; first scenario, When. *Proposed:* shape for the unattended case; no scenario covers it).
7. *Proposed.* The current process and the record of its publication can be read afterwards (Outputs; *Proposed* shape, no scenario covers it).
8. The published process marks which of its parts bind a Product Team (the data rules, legal holds and contract obligations it carries) and which are a service the team may depart from with a recorded reason (Legal 13; scenarios "The data rules, legal holds and contract obligations in the process bind" and "A team may depart from the rest of the process with a recorded reason").
9. At each ending the published process is read, not developed again (Legal 13; scenario "At an ending the published process is read, not developed again").
10. A customer non-renewal recorded in Sales & customer contracts' register enters the process like any other ending (Legal 9; scenario "A customer non-renewal goes to off-boarding").
11. Only the process's data steps wait for approved data rules; the rest of the process is drafted in parallel with the rules and may be published without them (Data Management & Security 15; scenario "Only the data steps wait for approved data rules").
12. The approved data rules and the privacy check reach Automation & agent tooling inside the process Contract support supplies, not by a separate hand-over (Data Management & Security 15; scenario "The data rules and the privacy check reach the tools inside the process").

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The process is to be drafted or published and what customer contracts provide for their ending has not been reviewed | `bss.not-ready.contract-ending-terms-not-reviewed` (*new*) | Nothing is published on assumed ending terms (precondition 2) | Has the ending terms reviewed, with the team that holds the contract register |
| The process is to say what is returned, kept or deleted and the Records manager has approved no data rules | `bss.not-ready.off-boarding-data-rules-not-approved`; `bss.not-found.no-off-boarding-data-rules-published` | The process states no data step; the rest of it may still be published (guarantees 2 and 11) | Asks Records management & retention for the rules; waits for the approval |
| *Proposed.* The process is to be published by an AI agent, or by anyone but a person holding the Contract counsel role | `bss.not-permitted.off-boarding-process-published-without-role-holder` (*new*) | Nothing is published; the process already current stays current (guarantee 6) | Puts the draft before the Contract counsel |
| This capability is asked to set, change or waive a data rule | `bss.declined.data-rules-set-in-records-management` (*new*) | No data rule is set here (guarantee 2) | Takes it to Records management & retention |
| This capability is asked to carry out, approve or refuse a customer's off-boarding | `bss.declined.off-boarding-carried-out-by-the-product-team` (*new*) | Nothing is ended, closed, returned, deleted, approved or refused here (guarantee 3) | The customer's Product Team carries the off-boarding out |
| The design is asked to say what a contract obliges or what the law requires | `bss.declined.legal-question-goes-to-expert-service` (*new*) | No legal judgement is written into the process on the designer's own account (guarantee 4) | Asks for contract obligation advice or an explanation of the legal constraint |
| *Proposed.* The process is asked for and none is published | `bss.not-found.no-off-boarding-process-published` (*new*) | Nothing is stated as the process | Asks Contract support; the Product Team side raises `pt.not-ready.off-boarding-process-not-published` |
| *Proposed.* A customer contract's ending terms and a data rule differ | `bss.undecided.data-rule-against-contract-term` | Neither is set aside on an assumption | Stops and raises the open question (open question 4) |
| *Proposed.* The ending terms, the data rules, feedback or the process are to cross between Contract support and a subdomain no context-map row links to it for that purpose, or the process is to be published through the service catalog | `bss.undecided.contract-support-handover-message` | Nothing is reported as handed over on an unrecorded link | Stops and raises the open question (open question 1) |
| *Proposed.* It must be said whether one process serves every product, or how it covers a product's retirement or a subscription stopped for non-payment | `bss.undecided.off-boarding-process-scope` (*new*) | No process is stated as covering a case no source places in it | Stops and raises the open question (open questions 2 and 5) |
| A team departs from a part of the process that binds (a data rule, a legal hold or a contract obligation) | `bss.not-permitted.departure-from-binding-off-boarding-part` (replaces `bss.undecided.departure-from-off-boarding-process`) | The binding part still applies (guarantee 8) | Follows the binding part; departs only from the rest, with a recorded reason |
| *Proposed.* The process is revised while an off-boarding is under way | `bss.undecided.off-boarding-under-way-on-revision` (*new*) | Nothing is assumed about which version the off-boarding follows | Stops and raises the open question (open question 6) |

## Rules enforced

- `pt:catalog/policy/team-carries-out-customer-off-boarding` (statements 1 and 3): guarantees 1 and 3; precondition 3.
- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: guarantee 4.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 2.
- Context-map design rule (interfaces to Product Teams are never routine approval gates): guarantee 3.
- Accepted entry, Exceptions, "A person leads": precondition 4; guarantee 6 (the person-publishes half).
- No external constraint is enforced: no law on ending a subscription or on a customer's data at its end is in the RAG.

## Related capabilities

Edges to capabilities of `bss:journey/subscription-end-data-disposition` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/off-boarding-process-development` | requires | `bss:capability/subscription-end-data-handling` | Precondition 3 holds only because that capability supplied the approved data rules (both at stage 1; its contract names Contract support as the one "whose off-boarding process the rules feed") |
| `pt:capability/customer-off-boarding` | requires | `bss:capability/off-boarding-process-development` | Its precondition 2 ("the off-boarding process has been supplied to the team") holds only because the process was published (`pt:catalog/contract/customer-off-boarding`; context-map row) |
| `tech:capability/customer-off-boarding-automation-tooling` | requires | `bss:capability/off-boarding-process-development` | The tools automate the published process, carried by the context-map row "The customer off-boarding process the tools automate". Replaces the earlier `precedes` edge (Decided by The Board, 13 December 2026 (contract-table review, G1-112)) |
| `bss:capability/off-boarding-process-development` | precedes | `pt:capability/customer-environment-closure` | Stage 1 before stage 4; the graph names closing the environment "as a step of the process". Mere order: no row carries the process to DevOps |

No edge is reported to `bss:capability/retention-schedule-management` (same stage; it feeds the data rules, not this capability) or to `bss:capability/contract-obligation-advice` (in this journey it is used at stage 2 for one customer's contract; its use in the design belongs to `bss:journey/customer-off-boarding-process-development`).

## Links

- Capability entry: [`../capabilities/off-boarding-process-development.md`](../capabilities/off-boarding-process-development.md)
- Specification: [`../specifications/off-boarding-process-development.feature`](../specifications/off-boarding-process-development.feature)
- Rules: [`../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md`](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?"; "Which subdomains hold customer off-boarding in each team?"; "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`contract-support-to-customer-success-accounts-customer-off-boarding-process.md`](contract-support-to-customer-success-accounts-customer-off-boarding-process.md) and [`contract-support-to-automation-agent-tooling-customer-off-boarding-process.md`](contract-support-to-automation-agent-tooling-customer-off-boarding-process.md), written in this run; [`records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding.md`](records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding.md) (the data rules reach the team by their own row).

## Open questions

1. Hand-overs with no context-map row: the contract ending terms in from Sales & customer contracts; the data rules in from Records management & retention; feedback in from Customer success & accounts; the process out to DevOps and Pricing & subscriptions; publication through the service catalog (entry, open question 5). Reported, not invented.
2. One process for every product, or one per product or contract form (entry, open question 2).
3. *Closed by Data Management & Security 15:* the process and the data rules are drafted in parallel, and only the data steps wait for approved rules (guarantee 11).
4. Which prevails where a contract's ending terms and a data rule differ (entry, open question 4). Needs agreement from `bss-data-management-security`.
5. How the process covers a product's retirement and a subscription stopped for non-payment (entry, open questions 7 and 8).
6. What happens to an off-boarding under way when the process is revised (entry, open question 9).
7. *Partly closed by Legal 13:* the data rules, legal holds and contract obligations inside the process bind; the rest is a service. Where a team's recorded reason is kept, and who besides the Contract counsel releases the process (entry, open question 6), stay open.
8. What the law requires, in the US (federal and the states involved, not listed) and in Canada: no source in the RAG.
