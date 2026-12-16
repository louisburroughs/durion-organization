---
id: pt:catalog/contract/sre-to-enterprise-risk-recovery-results
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/sre
  to: mgmt:subdomain/enterprise-risk
  carries: results of the team's recovery tests
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/sre, mgmt:subdomain/enterprise-risk]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - pt:catalog/capability/recovery-exercising
  - pt:catalog/contract/recovery-exercising
  - mgmt:catalog/contract/corporate-continuity-planning
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056 row 3)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (pt5-030, W)
---

# SRE to Enterprise risk, recovery results: cross-domain contract

Promises Enterprise risk (Management Team) that the results of a Product Team's recovery tests reach it from SRE, for the corporate continuity plan. It is a report and never a gate: nothing the team does waits on Enterprise risk (fourth open register, mgmt4-056 row 3).

The contract id and its event id are agreed by `mgmt-risk-compliance`, the receiving side, which consumes the event in `corporate-continuity-planning.yaml` (`propose-continuity-plan`) (fifth open register, pt5-030, stage 2).

## Context-map link realized

- Product Team context map, section 4, Management Team: "SRE | Results of the team's recovery tests, to Enterprise risk, for the corporate continuity plan; a report, never a gate (fourth open register, mgmt4-056 row 3) | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map: "Product Teams | Enterprise risk | Results of the team's recovery tests, from its SRE, for the corporate continuity plan; a report, never a gate (fourth open register, mgmt4-056 row 3) | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The journey stage is stage 8 of `pt:journey/backup-and-recovery-assurance`, "Report to corporate continuity", which uses `pt:capability/recovery-exercising` (fifth open register, pt5-047).

## Owner

SRE (Product Team, Product Development) owns the meaning of a recovery result: whether the product's rehearsed recovery met the approved backup and recovery requirements, or, until they are approved, the team's own recorded targets (`pt:catalog/contract/recovery-exercising`, guarantees 1 and 2; precondition 3). It governs this contract as the side that exposes it. Enterprise risk (`mgmt:capability/corporate-continuity-planning`) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The team's recovery results, as a report | Whether the product's rehearsed recovery met the approved requirements (or the team's recorded targets), as met or as a shortfall | no | Once the Site reliability engineer has confirmed the result (`pt:operation/recovery-exercising/approve-recovery-result`; `recovery-exercising` contract guarantees 1 and 6) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing | Nothing flows back on this row; the maps show one direction | no | n/a |

## Permitted interactions

An **agreed message** out of the team. It is not an approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| SRE | Send each confirmed recovery result, met or shortfall | Send a drafted result not yet confirmed; hold back a shortfall |
| Enterprise risk | Read the results and use them in the corporate continuity plan | Approve, stop or delay anything the team does; correct a shortfall (that is stage 9 of the assurance journey, Backup and restore operation) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Recovery result | Product Team | What `recovery-exercising` records: met or shortfall, against the approved requirements or the team's recorded targets |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A result is asked for that is not yet confirmed | `pt.not-ready.recovery-result-not-confirmed` | Waits; a draft is not a result |
| *Proposed.* A result is asked for and none is recorded | `pt.not-found.recovery-result-not-found` | Reads the results the team has; nothing is owed |

## Links

- Capability contracts on each side: [`recovery-exercising.md`](recovery-exercising.md) (guarantee 6); Management side: `mgmt:catalog/contract/corporate-continuity-planning` (input "A Product Team's recovery results").
- Event: `pt:event/recovery-exercising/recovery-results-reported`, emitted by `pt:operation/recovery-exercising/approve-recovery-result` and consumed by `mgmt:operation/corporate-continuity-planning/propose-continuity-plan`.
- Decisions: fourth open register, mgmt4-056 row 3; fifth open register, pt5-047 and pt5-030.

## Open questions

1. Closed (fifth open register, pt5-030, stage 2): `mgmt-risk-compliance` agrees the contract id and the event id, and the `consumes` entry is in `corporate-continuity-planning.yaml`.
2. How often results are sent beyond each confirmed rehearsal is not recorded (`recovery-exercising` open question 5).
