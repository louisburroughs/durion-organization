---
id: bss:catalog/contract/contract-support-to-automation-agent-tooling-customer-off-boarding-process
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/contract-support
  to: tech:subdomain/automation-agent-tooling
  carries: The customer off-boarding process the tools automate
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [bss:subdomain/contract-support, tech:subdomain/automation-agent-tooling]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/off-boarding-process-development, bss:catalog/specification/off-boarding-process-development, pt:catalog/policy/team-carries-out-customer-off-boarding, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)"]
---

# Contract support to Automation & agent tooling, the customer off-boarding process: cross-domain contract

Promises the Technical Team the current customer off-boarding process, so that the tools it builds automate that process and no other.

## Context-map link realized

- Business Support context map, section 4, Technical Team: "Contract support | The customer off-boarding process the tools automate | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Technical Team context map, Business Support Team: "Automation & agent tooling | The customer off-boarding process the tools automate | Into the Technical Team" (`ontologies/technical/domain-models/context-map.md`).

The two maps word it the same. Both give one direction only (out of Business Support); neither carries back what the tools can and cannot automate (open question 1).

## Owner

Contract support (Business Support Team, Legal) owns the meaning of the off-boarding process that is exposed. Automation & agent tooling (Technical Team) is its customer and builds the tools (Decisions from review, "Which subdomains hold customer off-boarding in each team?"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The process the tools automate | The current off-boarding process, and each published revision of it, with the approved data rules and the privacy check of its data steps inside it (Data Management & Security 15) | no | Once a person holding the Contract counsel role has published it. None is written yet |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing a source records | Open: whether Contract support needs to know what the tools automate before it revises the process (open question 1) | no | Open |

## Permitted interactions

An **agreed message** between two teams: the published process, and each revision. Neither side approves the other's work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Automation & agent tooling (Technical Team) | Read the current process and build tools that automate it | Change the process; run the tools for a Product Team (the Technical Team runs nothing in production) |
| Contract support | Publish the process and its revisions, and explain them | Build the tools or decide how they are built; set a data rule |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Off-boarding process | Product Team | Business Support's and the Technical Team's glossaries hold it with the same meaning |
| Customer off-boarding | Product Team | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The process is asked for and none is published | `bss.not-found.no-off-boarding-process-published` | Asks Contract support; builds nothing on an assumed process |
| *Proposed.* What the tools automate, or a need to change the process, is to come back | `bss.undecided.contract-support-handover-message` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`off-boarding-process-development.md`](off-boarding-process-development.md); Technical Team side: [`customer-off-boarding-automation-tooling.md`](../../../technical/knowledge-catalog/contracts/customer-off-boarding-automation-tooling.md).
- Specifications: [`../specifications/off-boarding-process-development.feature`](../specifications/off-boarding-process-development.feature)
- Rules: [`../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md`](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md) (statements 1 and 4)
- Decisions: Business Support domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?" and "Which subdomains hold customer off-boarding in each team?"

## Open questions

1. The row is one-way. Whether what the tools can automate, or a step they cannot, comes back to Contract support is not carried by a row.
2. *Closed by Data Management & Security 15 (7 December 2026):* the data rules and the privacy check reach Automation & agent tooling inside the process Contract support supplies, on this row; no separate row carries them. The Technical side records it in its accepted entry (Exceptions, "The data rules come inside the process").
3. Whether a revision of the process obliges a revision of the tools, and by when, is not recorded (`tech:journey/off-boarding-automation-revision`).
