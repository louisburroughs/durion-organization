---
id: tech:catalog/contract/non-production-isolation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/non-production-isolation
graph_nodes: [tech:capability/non-production-isolation]
sources:
  - tech:catalog/capability/non-production-isolation
  - tech:catalog/specification/non-production-isolation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/customer-off-boarding-automation-tooling
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-78, tech3-061; A6)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Non-production isolation: capability contract

Promises the Technical Team roles who build and test tools in a sandbox, among them the Off-boarding automation engineer, that the sandbox reaches no production system and no Product Team's product-development sandbox, that a sandbox found to reach one, or found holding customer or personal data Business Support's policy does not allow, is recorded as a breach, and that the roles testing in a breached sandbox are told their tools must be tested again. The names "the isolation rules" and "the isolated sandbox" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The provisioned sandbox, for isolation and upkeep | That a sandbox exists and is to be kept separate | Tools-development sandboxes (Sandbox provisioning), inside the subdomain | no | always |
| The isolation rules | The access and network rules that keep a sandbox separate. Open: what they hold (entry, open question 2) | Sandbox steward (`tech:role/sandbox-steward`) | no | always |
| The rules for data in a sandbox | Which data may enter a sandbox: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (steward survey decision, AI & Agent Engineering 12; The Board, P-78, tech3-061, 10 December 2026; sandbox policy, point 4), confirmed by The Board (K-21). A copy of a product's own application enters only on the four conditions of P-21, and product material only with its personal data masked first (C-05; The Board, fourth open register) | Business Support's Data Management & Security, whose answer governs (FINAL-SET A6); written in the sandbox policy. No context-map row carries it to this subdomain (entry, open question 1) | no | when data is to be placed in a sandbox, or a sandbox's data is checked |
| A finding that a sandbox reaches production | That a sandbox reaches a production system or a Product Team's sandbox, or holds data it may not hold. Open: how it is found (entry, open question 5) | Sandbox steward | no | when there is one |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The isolated sandbox | That a sandbox is kept separate from production and from the Product Teams' sandboxes | The role that stated the need; Technology research & experiments (context-map row "sandboxes for experiments"). In this journey the Off-boarding automation engineer, Automation & agent tooling: open, no context-map row (entry, open question 6) | no |
| A recorded isolation breach | That a sandbox was found reaching production or a Product Team's sandbox, or holding data it may not hold | Sandbox steward; Tools-development sandboxes (Sandbox upkeep, for restoring isolation). To Business Support's security and risk: open, no context-map row (entry, open question 4) | no |
| Notice that tools tested in the sandbox must be tested again | That tools tested in a breached sandbox are to be retested before they are relied on | The roles that tested tools in the sandbox; in this journey, the Off-boarding automation engineer (Automation & agent tooling). Open: no context-map row (entry, open question 6) | no |

## Preconditions

1. The sandbox has been provisioned (Sandbox provisioning, guarantee 1; output "The provisioned sandbox, for isolation and upkeep").
2. Isolation rules exist for the sandbox (graph mode reason of `tech:capability/non-production-isolation`, candidate). Open: what they hold and where they are kept (entry, open question 2).
3. The sandbox is a tools-development sandbox of the Technical Team: neither a production system nor a Product Team's product-development sandbox (`tech:catalog/policy/tools-development-sandboxes-are-non-production`).

## Guarantees

1. The sandbox reaches no production system ("A provisioned sandbox is kept separate from production and from Product Teams' sandboxes").
2. The sandbox reaches no Product Team's product-development sandbox (same scenario).
3. In `tech:journey/off-boarding-automation-release`, the off-boarding tools under test reach no production system of any product, and the Technical Team runs nothing in a Product Team's production environment ("Off-boarding tools are tested only in an isolated sandbox"; `tech:catalog/contract/customer-off-boarding-automation-tooling`, guarantee 5).
4. No sandbox is connected to a production system or to a Product Team's sandbox on request ("A sandbox is not connected to production or to a Product Team's sandbox on request").
5. A sandbox found reaching production or a Product Team's sandbox is recorded as a breach, and the Sandbox steward knows of it ("A sandbox found reaching production is recorded as a breach").
6. A sandbox found holding customer or personal data, or any data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (P-78), is recorded as a breach in the same way, and no such data is placed in a sandbox on request ("A sandbox found holding data it may not hold is recorded as a breach"; steward survey decision, AI & Agent Engineering 12).
7. When a breach is recorded, the roles that tested tools in the sandbox are told that those tools must be tested again; the retest itself is done where the tools are built ("Tools tested in a breached sandbox are to be tested again"; same decision).

Not promised, because nothing recorded supports it: that work stops while a breach is open (entry, open question 3); that a breach is reported to Business Support, or how (entry, open question 4); how quickly a breach is found or recorded. Moving records still to be kept before a sandbox is retired is Sandbox upkeep's (`tech:catalog/contract/sandbox-upkeep`, guarantee 7).

## Error behaviour

`tech.not-found.sandbox-not-found` and `tech.undecided.sandbox-data-rules-not-stated` (retired by K-21; settled by `tech.declined.data-not-allowed-in-sandbox`) exist (the second narrowed by P-78); `tech.declined.data-not-allowed-in-sandbox` is new with the third open register; the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Isolation is to be applied, or checked, for a sandbox that is not known | `tech.not-found.sandbox-not-found` | Nothing changes | States which sandbox, or has it provisioned first |
| No isolation rules exist for the sandbox | `tech.not-found.isolation-rules-not-available` | The sandbox is not recorded as isolated | Asks the Sandbox steward for the rules. Open: how they come to exist (entry, open question 2) |
| A sandbox is asked to be connected to a production system or to a Product Team's product-development sandbox | `tech.declined.sandbox-connection-to-production` | The connection is not made; guarantees 1, 2 and 4 hold | Tests in the isolated sandbox; a Product Team uses its own sandboxes |
| Customer or personal data, or any data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts, is to be placed in the sandbox (for example to test the off-boarding tools) | `tech.declined.data-not-allowed-in-sandbox` (new, P-78) | No such data enters (guarantee 6) | Tests without it, on synthetic data or the team's own test accounts |
| Data other than synthetic data, the team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts is to go into the sandbox (customer or personal data never does; K-21, The Board, 10 December 2026; replaces the earlier open question) | `tech.declined.data-not-allowed-in-sandbox` | That data does not enter; the rest of the work goes on without it | Declines that data and says which kinds are allowed |
| A breach is recorded and is to be reported to Business Support, and no agreed path or rule says how | `tech.undecided.isolation-breach-reporting-path` | The breach stays recorded here; nothing is reported on an assumed path | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 3, guarantees 1 to 4, and the error `tech.declined.sandbox-connection-to-production`; point 3 in guarantees 6 and 7.

## Related capabilities

Edges to other capabilities of `tech:journey/off-boarding-automation-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Non-production isolation | requires | Sandbox provisioning (`tech:capability/sandbox-provisioning`) | Precondition 1 holds only because Sandbox provisioning set the sandbox up (its guarantee 1 and its output "The provisioned sandbox, for isolation and upkeep"); both are in stage 3 |
| Non-production isolation | parallel_with | Customer off-boarding automation tooling (`tech:capability/customer-off-boarding-automation-tooling`) | Both are in stage 3: the sandbox is kept separate while the tools are built and tested in it (guarantee 3; that contract's guarantee 5). Not `requires`: that contract's preconditions name a tested build, not isolation |

## Links

- Capability entry: [`../capabilities/non-production-isolation.md`](../capabilities/non-production-isolation.md)
- Specification: [`../specifications/non-production-isolation.feature`](../specifications/non-production-isolation.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, scope decision "Production operations" and Decisions from review, "Lab environments"
- Cross-domain contracts it relies on: none exists, and none was written. The only context-map row for this subdomain (to Technology research & experiments, "sandboxes for experiments") is inside one domain. The isolated sandbox used by Automation & agent tooling, and a breach reported to Business Support, cross a boundary with no context-map row (reported in the run notes).

## Open questions

1. Which data may enter a sandbox (entry, open question 1): *decided* (AI & Agent Engineering 12; The Board, P-78, tech3-061, 10 December 2026): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; customer data may not be used to test the off-boarding tools. Confirmed by The Board (K-21); the conditions for a copy of a product's application (P-21) and masking before hand-over (C-05) were added in the fourth open register. Still open: no context-map row carries the rule to this subdomain.
2. What the isolation rules hold and where they are kept (entry, open question 2): precondition 2 cannot be traced to a capability.
3. Whether work stops while a breach is open (entry, open question 3).
4. How a breach reaches Business Support (entry, open question 4).
5. How a breach is found (entry, open question 5): the fourth input names the fact, not how it arises.
6. The mode is deterministic. Whether the rules are applied on provisioning with nobody calling, or a role holder applies them each time, is not recorded.
