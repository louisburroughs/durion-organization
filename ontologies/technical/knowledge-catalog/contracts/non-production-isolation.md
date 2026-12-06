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
---

# Non-production isolation: capability contract

Promises the Technical Team roles who build and test tools in a sandbox, among them the Off-boarding automation engineer, that the sandbox reaches no production system and no Product Team's product-development sandbox, and that a sandbox found to reach one is recorded as a breach. It promises nothing about the data a sandbox holds. The names "the isolation rules" and "the isolated sandbox" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The provisioned sandbox, for isolation and upkeep | That a sandbox exists and is to be kept separate | Tools-development sandboxes (Sandbox provisioning), inside the subdomain | no | always |
| The isolation rules | The access and network rules that keep a sandbox separate. Open: what they hold (entry, open question 2) | Sandbox steward (`tech:role/sandbox-steward`) | no | always |
| The rules for data in a sandbox | Which data may enter a sandbox | Security policy & risk (Business Support Team). Open: not stated, and no context-map row carries them to this subdomain (entry, open question 1) | no | Open |
| A finding that a sandbox reaches production | That a sandbox reaches a production system or a Product Team's sandbox. Open: how it is found (entry, open question 5) | Sandbox steward | no | when there is one |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The isolated sandbox | That a sandbox is kept separate from production and from the Product Teams' sandboxes | The role that stated the need; Technology research & experiments (context-map row "sandboxes for experiments"). In this journey the Off-boarding automation engineer, Automation & agent tooling: open, no context-map row (entry, open question 6) | no |
| A recorded isolation breach | That a sandbox was found reaching production or a Product Team's sandbox | Sandbox steward; Tools-development sandboxes (Sandbox upkeep, for restoring isolation). To Business Support's security and risk: open, no context-map row (entry, open question 4) | no |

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

Not promised, because nothing recorded supports it: anything about the data a sandbox holds beyond its being non-production (entry, open question 1); that work stops while a breach is open (entry, open question 3); that a breach is reported to Business Support, or how (entry, open question 4); how quickly a breach is found or recorded.

## Error behaviour

`tech.not-found.sandbox-not-found` and `tech.undecided.sandbox-data-rules-not-stated` exist; the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Isolation is to be applied, or checked, for a sandbox that is not known | `tech.not-found.sandbox-not-found` | Nothing changes | States which sandbox, or has it provisioned first |
| No isolation rules exist for the sandbox | `tech.not-found.isolation-rules-not-available` | The sandbox is not recorded as isolated | Asks the Sandbox steward for the rules. Open: how they come to exist (entry, open question 2) |
| A sandbox is asked to be connected to a production system or to a Product Team's product-development sandbox | `tech.declined.sandbox-connection-to-production` | The connection is not made; guarantees 1, 2 and 4 hold | Tests in the isolated sandbox; a Product Team uses its own sandboxes |
| Data is to be placed in the sandbox (for example to test the off-boarding tools) and no rule says which data may enter | `tech.undecided.sandbox-data-rules-not-stated` | No data enters on an assumption | Stops and raises the open question (entry, open question 1) |
| A breach is recorded and is to be reported to Business Support, and no agreed path or rule says how | `tech.undecided.isolation-breach-reporting-path` | The breach stays recorded here; nothing is reported on an assumed path | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 3, guarantees 1 to 4, and the error `tech.declined.sandbox-connection-to-production`.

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

1. Which data may enter a sandbox (entry, open question 1): the third input is open, and no guarantee covers data.
2. What the isolation rules hold and where they are kept (entry, open question 2): precondition 2 cannot be traced to a capability.
3. Whether work stops while a breach is open (entry, open question 3).
4. How a breach reaches Business Support (entry, open question 4).
5. How a breach is found (entry, open question 5): the fourth input names the fact, not how it arises.
6. The mode is deterministic. Whether the rules are applied on provisioning with nobody calling, or a role holder applies them each time, is not recorded.
