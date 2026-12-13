---
id: pt:catalog/contract/go-live-readiness-check
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/go-live-readiness-check
graph_nodes: [pt:capability/go-live-readiness-check]
sources:
  - pt:catalog/capability/go-live-readiness-check
  - pt:catalog/specification/go-live-readiness-check
  - pt:catalog/contract/recovery-exercising
  - pt:catalog/contract/reliability-monitoring
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-043)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-042)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-043)
---

# Go-live readiness check: capability contract

Promises the Product Team, and the customers it is about to serve, that a product does not serve its first customers until a recovery rehearsal has been recorded as met, its monitoring is working and a role has approved the go-live, and that the checks are made against the approved backup and recovery requirements or, until they are approved, the team's own recorded targets. Written for `pt:journey/production-environment-establishment`, stage 6. It sits in **SRE** (`pt:subdomain/sre`). A draft of a candidate capability; the roles named are candidates (the approver is The Board's answer R-35 of 10 December 2026, still a candidate role), and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A recorded recovery result | Whether a rehearsal of recovery was recorded as met, and any shortfall | Recovery exercising (SRE; `pt:catalog/contract/recovery-exercising`, guarantee 5) | no | always |
| Whether monitoring is working | That the product's monitoring is in place and working | Reliability monitoring (SRE; `pt:catalog/contract/reliability-monitoring`, guarantee 7) | no | always |
| The approved backup and recovery requirements | What recovery must meet | Standards, Management Team (not written; see Backup and restore operation, open question 1) | no | when approved |
| The team's own recorded targets | What recovery and monitoring must meet until requirements are approved | SRE. Open: where they are recorded | no | until requirements are approved |
| The go-live approval | That the Delivery engineer approves or declines the go-live | Delivery engineer (`pt:role/delivery-engineer`), never the role that ran the check (third open register, R-35, pt3-075) | no | always, before the product serves its first customers |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of the check | Whether the rehearsal and the monitoring passed, and against what | SRE; the Delivery engineer | no |
| A go-live, approved or declined | Whether the product may serve its first customers | SRE; DevOps (which switches the product on to customers; same domain) | no |

## Preconditions

1. A recovery rehearsal has been recorded as met (scenario "A product without a passed recovery rehearsal is not ready"; made true by `pt:capability/recovery-exercising`, guarantee 5; Product Development 6).
2. The product's monitoring is working (scenario "A product without working monitoring is not ready"; made true by `pt:capability/reliability-monitoring`, guarantee 7; Product Development 6).
3. There is something to check against: approved backup and recovery requirements, or the team's own recorded targets (scenarios "The check is made against the approved requirements or, until then, the team's recorded targets" and "Neither approved requirements nor recorded targets leave nothing to check against").
4. The Delivery engineer, who did not run the check, has approved the go-live (scenario "The product serves its first customers only once the role has approved the go-live"; open register, pt-043; third open register, R-35).

## Guarantees

1. The checks run without anyone's approval beforehand and their result is recorded and drafted for approval (scenario "The checks run without anyone's approval"; mode decided in the open register, pt-043).
2. A product does not serve its first customers without a recovery rehearsal recorded as met and working monitoring (scenarios "A product without a passed recovery rehearsal is not ready", "A product without working monitoring is not ready"; Product Development 6).
3. A product does not serve its first customers before the role has approved the go-live, and a declined go-live does not stand; a declined go-live never turns a failed check into a passed one (scenarios "The product serves its first customers only once the role has approved the go-live", "A declined go-live does not stand").
4. The check is made against the approved requirements or, until they are approved, the team's own recorded targets (scenario "The check is made against the approved requirements or, until then, the team's recorded targets"; Product Development 6).
5. It rehearses nothing, sets no requirement or target and changes no monitoring (capability entry, Exceptions; no scenario).

It promises nothing about what the requirements or targets say.

## Error behaviour

Codes marked existing are in `contracts/errors.md`; the others are new and are listed in the notes of the open-register apply (`apply/pt-product-development.md`).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No rehearsal is recorded as met (precondition 1) | `pt.not-ready.go-live-recovery-rehearsal-not-passed` (existing) | The product does not serve its first customers | Rehearses recovery and corrects any shortfall |
| Monitoring is not working (precondition 2) | `pt.not-ready.go-live-monitoring-not-working` (existing) | The product does not serve its first customers | Sets up or repairs the monitoring |
| No requirements are approved and no targets recorded (precondition 3) | `pt.not-ready.go-live-targets-not-recorded` (new) | The product does not serve its first customers | Has the team record its targets, or asks Standards for the approved requirements |
| The go-live is to take effect and the Delivery engineer has not approved it (precondition 4) | `pt.not-ready.go-live-not-approved` (new) | The product does not serve its first customers | Takes the result to the Delivery engineer |
| The role declines the go-live | `pt.declined.go-live-not-accepted` (new) | The product does not serve its first customers | Changes what the role asked for and checks again |
| A check result is looked for and none exists | `pt.not-found.go-live-check-not-found` (new) | Nothing is changed | Has the check run |

## Rules enforced

None in the catalog. Guarantees 2 and 4 rest on the Product Development 6 decision; guarantees 1 and 3 on the mode decided in the open register (pt-043).

## Related capabilities

Used at stage 6 of `pt:journey/production-environment-establishment`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/go-live-readiness-check` | requires | `pt:capability/recovery-exercising` | Before first customers, the check requires a passed recovery rehearsal (decisions-steward-survey, Product Development 6) |
| `pt:capability/go-live-readiness-check` | requires | `pt:capability/reliability-monitoring` | Before first customers, the check requires working monitoring (decisions-steward-survey, Product Development 6) |

## Links

- Capability entry: [`../capabilities/go-live-readiness-check.md`](../capabilities/go-live-readiness-check.md)
- Specification: [`../specifications/go-live-readiness-check.feature`](../specifications/go-live-readiness-check.feature)
- Related contracts: [`recovery-exercising.md`](recovery-exercising.md), [`reliability-monitoring.md`](reliability-monitoring.md)

## Open questions

1. **The approving role and the accountable role** (open register, pt-044). The accountable role was answered on 9 December 2026 (CONFIRMATIONS, "3 (roles)"): the Site reliability engineer (`pt:role/site-reliability-engineer`), a candidate role (open register 2, pt2-042). The approving role is answered (third open register, R-35, pt3-075, 10 December 2026): the Delivery engineer (`pt:role/delivery-engineer`), not the role that ran the check. The graph needs a `relates_to` edge from the Delivery engineer to this capability (for the steward).
2. **The approved requirements are not written**; where the team's own targets are recorded is open.
3. **Realization** is for Component sourcing to propose.
