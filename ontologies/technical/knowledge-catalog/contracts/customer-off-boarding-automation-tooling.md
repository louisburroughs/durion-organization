---
id: tech:catalog/contract/customer-off-boarding-automation-tooling
status: accepted
steward: tech:role/off-boarding-automation-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/customer-off-boarding-automation-tooling
graph_nodes: [tech:capability/customer-off-boarding-automation-tooling]
sources:
  - tech:catalog/capability/customer-off-boarding-automation-tooling
  - tech:catalog/specification/customer-off-boarding-automation-tooling
  - pt:catalog/policy/team-carries-out-customer-off-boarding
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/contract/customer-off-boarding
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)
  - ontologies/technical/domain-models/decisions-steward-survey.md (K-21)
  - bss:catalog/contract/contract-support-to-automation-agent-tooling-customer-off-boarding-process
---

# Customer off-boarding automation tooling: capability contract

Promises a Product Team that the off-boarding tools it is offered were built to the process Business Support supplied and approved by a person before they reached it; and promises every team that the Technical Team runs none of them on a product, develops no process and sets no data rule. It states no law. The grouping of inputs and outputs, and the name "off-boarding tools", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The off-boarding process | The process the tools automate | Contract support, Business Support Team (context-map row "The customer off-boarding process the tools automate") | no | always |
| The data rules | What is returned, kept or deleted, once approved | Records management & retention, Business Support Team, carried inside the process Contract support supplies, on the row "The customer off-boarding process the tools automate" (Business Support decisions-steward-survey, Data Management & Security 15) | no | to build the data steps |
| The privacy requirements for data return and deletion | What Business Support's privacy check asks of the tools | Business Support, carried inside the process Contract support supplies, as for the data rules (Data Management & Security 15) | no | to build the data steps |
| *Proposed.* Which steps are to be automated | The steps of the process the tools carry out, and those left with a person | Open: not decided (entry, open question 2) | no | Open |
| Automation tools and frameworks to build on | What the off-boarding tools are built from | Agent tooling engineer (`tech:role/agent-tooling-engineer`); same subdomain | no | always |
| A ready sandbox | That a tools-development sandbox is set up for building and testing | Tools-development sandboxes (Technical Team; Sandbox provisioning), context-map row "a ready sandbox; notice of a breach that requires retesting" (AI & Agent Engineering 11 and 12) | no | to test |
| The approval | Approved or declined | Off-boarding automation engineer (`tech:role/off-boarding-automation-engineer`) | no | before the tools are available to any team |
| A change or a fault | That the process or data rules were revised, or that a Product Team reports the tools misbehaving | Contract support (by the row above, for the process); *Proposed:* Open for a Product Team's report (entry, open question 6) | no | when there is one |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Built off-boarding tools, awaiting approval | The tools as built and tested; available to no team | Off-boarding automation engineer | no |
| The approved off-boarding tools | Tools a Product Team can run on its own product, built to the supplied process | Customer success & accounts (Product Team), by the context-map row "Tools that automate customer off-boarding". *Proposed:* Open: whether they pass through the Technical Team's component release and documentation first (entry, open question 5) | no |
| *Proposed.* That nothing was built or approved | That no tools exist for the process, or that the build was declined | Whoever asked | no |
| The withdrawal of the approval | That a failed validation or packaging has withdrawn the approval and the tools return for change (AI & Agent Engineering 8 and 11) | Automation & agent tooling; Agent tooling engineer | no |
| The released version for the register | The released version of the tools, for the one register with the teams that adopt it (AI & Agent Engineering 1) | Reusable frameworks & components (Recommendation and adoption register), context-map row "released versions for the one register; adopting teams back" (AI & Agent Engineering 1) | no |

## Preconditions

1. The customer off-boarding process has been supplied from Contract support (specification, first and third scenarios; `bss:capability/off-boarding-process-development`).
2. Off-boarding tools have been built to that process and tested in a tools-development sandbox (first and fifth scenarios).
3. The Off-boarding automation engineer has approved the built tools (first and second scenarios; graph mode).

## Guarantees

1. The tools follow the process supplied from Contract support and no other; none is built to an assumed process ("No tools are built to a process Business Support has not supplied").
2. No tools are available to any Product Team until the Off-boarding automation engineer has approved them; built tools change nothing and no customer's off-boarding rests on them ("Built tools have no effect until the Off-boarding automation engineer has approved them"; rests on the candidate mode).
3. Approved tools are available to the Product Teams, in Customer success & accounts, to run on their own products ("Tools built to the published off-boarding process become available to Product Teams once approved").
4. The Technical Team runs none of the tools on any product and returns, keeps or deletes no customer's data ("The Technical Team does not run the tools on any product").
5. The tools are developed and tested in the Technical Team's tools-development sandboxes, never in a production environment ("The tools are developed and tested outside production").
6. The capability supplies tools only: it develops no off-boarding process, sets no data rule, approves no off-boarding case and lifts no legal hold or retention rule; each stays where it sits (entry, Exceptions; `pt:catalog/contract/customer-off-boarding`, guarantees 2 and 3; no scenario of its own).
7. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used to test the tools in a sandbox, never customer or personal data; tools tested in a sandbox that held forbidden data are tested again ("Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) are used to test the tools"; "Tools tested in a sandbox that held forbidden data are retested"; AI & Agent Engineering 12; P-78, third open register, settled by K-21).
8. Approved tools go on only along the full innovation path, and a failed validation or packaging withdraws the approval and returns them for change ("Approved tools follow the full innovation path"; "A failed validation or packaging withdraws the approval"; AI & Agent Engineering 8 and 11).
9. Every released version is entered in the one register, with the teams that adopt it ("A released version is entered in the one register"; AI & Agent Engineering 1).
10. The data rules and the privacy requirements are taken only as they arrive inside the process Contract support supplies; the tools' steps that return, keep or delete data wait for approved rules, and the other steps do not wait for them ("The data steps wait for approved rules; the other steps do not"; Data Management & Security 15).

## Error behaviour

`tech.declined.data-not-allowed-in-sandbox` replaces `tech.undecided.sandbox-data-rules-not-stated` here (P-78, settled by K-21); the other codes are new with this contract and are proposed in the notes. `tech.not-ready.retest-after-sandbox-breach` and `tech.withdrawn.agent-tooling-approval-withdrawn` follow from the steward survey (AI & Agent Engineering 8, 11 and 12), and `tech.not-ready.off-boarding-data-rules-not-approved` from Data Management & Security 15; they are listed for the error vocabulary in the survey knock-on notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Tools are to be built and the off-boarding process has not been supplied | `tech.not-ready.off-boarding-process-not-supplied` | Nothing is built to an assumed process (guarantee 1) | *Proposed:* Asks Contract support (Business Support Team) for the process |
| Tools are to be approved and none have been built and tested | `tech.not-ready.off-boarding-tools-not-built` | Nothing is approved | Has the tools built and tested first |
| Tools are asked for, or are to be run, and the Off-boarding automation engineer has not approved them | `tech.not-ready.off-boarding-tools-not-approved` | No tools are available to the team (guarantee 2) | Puts the built tools to the Off-boarding automation engineer; *Proposed:* the team carries the process out without them meanwhile (Open: the Product Team's question) |
| *Proposed.* The Off-boarding automation engineer declines the built tools | `tech.declined.off-boarding-tools-not-accepted` | The build does not stand; tools already approved stay as they are | Changes the build and proposes it again |
| *Proposed.* Approved tools are asked for and none exist | `tech.not-found.no-off-boarding-tools-available` | Nothing is returned; unapproved tools are not returned in their place | Checks whether the process has been supplied and a build proposed |
| The capability is asked to run the tools on a product, carry out an off-boarding, return, keep or delete a customer's data, develop the process, set a data rule or approve a case | `tech.declined.outside-off-boarding-tooling` | None of it is done here (guarantees 4 and 6) | The Product Team for its own off-boarding; Contract support for the process; Records management & retention for the data rules |
| *Proposed.* It must be said which steps the tools automate and which stay with a person | `tech.undecided.off-boarding-steps-to-automate` | No step is automated on an assumption | Stops and raises the open question (entry, open question 2) |
| The tools' data steps are to be built or checked and approved data rules or the privacy requirements have not arrived inside the process Contract support supplies | `tech.not-ready.off-boarding-data-rules-not-approved` | Nothing about returning, keeping or deleting data is built on an assumed rule; the other steps go on (guarantee 10) | Waits for the approved rules inside Contract support's process |
| Data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts is to be used to test the tools (P-78) | `tech.declined.data-not-allowed-in-sandbox` (K-21) | The data does not go into the sandbox and nothing is tested with it (guarantee 7) | Uses synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts |
| The sandbox the tools were tested in is found to have held data Business Support's policy does not allow | `tech.not-ready.retest-after-sandbox-breach` | The tools are not approved, or not kept approved, until tested again (guarantee 7) | Tests the tools again in a sandbox that holds no forbidden data |
| The tools' validation or packaging has failed | `tech.withdrawn.agent-tooling-approval-withdrawn` | The approval is withdrawn; the tools are available to no team as released (guarantee 8) | Changes the tools and proposes them again |
| *Proposed.* Approved tools are to be released and documented through another domain of the Technical Team, a fault report is to come back from a Product Team, or teams using an older version are to be told, and no agreed link carries it | `tech.undecided.off-boarding-tools-release-and-fault-route` | The approved tools stay available by the recorded row; nothing else crosses on an unrecorded link | Stops and raises the open question (entry, open questions 5 and 6) |
| *Proposed.* A Technical Team role is asked to take part in a live return of a customer's data | `tech.undecided.technical-role-in-live-data-return` | Nothing is run by the Technical Team (guarantee 4) | Stops and raises the open question (entry, open question 1) |

## Rules enforced

- `pt:catalog/policy/team-carries-out-customer-off-boarding`: statement 1 shows as precondition 1 and guarantee 1; statement 3 as guarantee 6; statement 4 as guarantees 3 and 4.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 2 and guarantee 5.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 6 (the holder of the data carries the rules out; the tools lift nothing).
- Guarantee 2 rests on the graph's candidate mode and its reason; no rule in a catalog states it.

## Related capabilities

Edges to other capabilities of `bss:journey/subscription-end-data-disposition` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer off-boarding automation tooling | requires | Off-boarding process development (`bss:capability/off-boarding-process-development`) | Precondition 1 holds only because that capability supplied the process (stage 1 before stage 3; context-map row "The customer off-boarding process the tools automate") |
| Customer off-boarding automation tooling | precedes | Customer off-boarding (`pt:capability/customer-off-boarding`) | Both are stage 3; the approved tools are what the team runs when it carries the off-boarding out (context-map row "Tools that automate customer off-boarding"). Not `requires`: that contract leaves open whether the tools are a condition of off-boarding |
| Customer off-boarding automation tooling | parallel_with | Customer environment and data migration (`pt:capability/customer-environment-and-data-migration`) | Both are stage 3; no source shows either using the other's output. Its contract is being written in the same run and may show more |

Not reported: an edge with Subscription-end data handling (`bss:capability/subscription-end-data-handling`). The data rules it supplies reach the tools only inside the process Contract support supplies (Data Management & Security 15), so the `requires` edge to Off-boarding process development carries them. No edge to the capabilities of stages 2, 4, 5 and 6: no source shows the tooling handing anything to them.

## Links

- Capability entry: [`../capabilities/customer-off-boarding-automation-tooling.md`](../capabilities/customer-off-boarding-automation-tooling.md)
- Specification: [`../specifications/customer-off-boarding-automation-tooling.feature`](../specifications/customer-off-boarding-automation-tooling.feature)
- Rules: [`team-carries-out-customer-off-boarding`](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md), [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?", "Which subdomains hold customer off-boarding in each team?" and "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: [`automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding.md`](automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding.md) (draft, written with this contract). The row that brings the process in: [`contract-support-to-automation-agent-tooling-customer-off-boarding-process.md`](../../../business-support/knowledge-catalog/contracts/contract-support-to-automation-agent-tooling-customer-off-boarding-process.md) (Business Support Team).

## Open questions

1. What the capability does at the moment a customer's data is returned; guarantee 4 is written on the footing that the team runs tools already built (entry, open question 1).
2. Which steps are automated; the fourth input is open (entry, open question 2).
3. Decided: the data rules and the privacy check reach the tooling inside the process Contract support supplies, and only the data steps wait for approved rules (Data Management & Security 15; entry, open question 3).
4. Decided: retesting after a breach (AI & Agent Engineering 12); only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts, no customer or personal data (P-78, third open register, tech3-061; entry, open question 4).
5. Decided: this capability approves the release, the full innovation path applies and every released version goes in the one register (AI & Agent Engineering 1, 8 and 11); the context-map rows to Reusable frameworks & components and Generalization & validation are recorded (AI & Agent Engineering 1 and 11) (entry, open question 5).
6. How a fault report comes back and what teams on an older version do (entry, open question 6).
7. Whether drafting and approval are steps of different role holders; the graph names one accountable role.
8. Guarantee 6 has no scenario of its own.
