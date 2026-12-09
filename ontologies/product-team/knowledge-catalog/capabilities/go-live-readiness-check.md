---
id: pt:catalog/capability/go-live-readiness-check
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/go-live-readiness-check]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/recovery-exercising
  - pt:catalog/capability/reliability-monitoring
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-043)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-042)
---

# Go-live readiness check

Checking, before a product serves its first customers, that a recovery rehearsal has passed and that monitoring works, against the approved backup and recovery requirements or, until they are approved, the team's own recorded targets. In the journey "Establishing the product's production environment" it is stage 6 (`pt:journey/production-environment-establishment`).

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`). The graph relates it to two capabilities in the same subdomain: it `requires` [Recovery exercising](recovery-exercising.md) (a passed rehearsal) and [Reliability monitoring](reliability-monitoring.md) (working monitoring).

## Roles

All roles are candidates. None is agreed.

- **Approver of the go-live:** a role approves the go-live (open register, pt-043). *Proposal:* the Site reliability engineer (`pt:role/site-reliability-engineer`), who is accountable for both capabilities the check reads. - **Accountable:** the Site reliability engineer (`pt:role/site-reliability-engineer`) (The Board, 9 December 2026: open register confirmations, point 3).

## How it is done

Decided (open register, pt-043; The Board's confirmation of 9 December 2026):

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason:** *Proposal* wording: "The checks run automatically (the recovery rehearsal has passed, monitoring works); a role approves the go-live."
- **Realization:** Technical Team's Component sourcing gives the proposal (not made here).

## Starts when

A product is about to serve its first customers (`pt:journey/production-environment-establishment`, stage 6), after the first recovery rehearsal (stage 4) and the setting up of monitoring (stage 3).

## Ends when

The go-live is approved by the role, recorded with the result of both checks; or the check shows the product is not ready and the product does not serve its first customers.

## Exceptions

Settled by a recorded decision:

- **No go-live without a passed rehearsal and working monitoring** (Product Development 6, 7 December 2026). The check is made against the approved backup and recovery requirements or, until they are approved, the team's own recorded targets.
- **The checks are automatic; the approval is not.** An AI agent may run the checks and draft the result; only the role's approval lets the product serve its first customers.
- **The check applies before the first customers only.** Later rehearsals are Recovery exercising's.

Not settled; each is an open question:

- The approved backup and recovery requirements are not written (see [Backup and restore operation](backup-and-restore-operation.md), open question 1).
- Who holds the approval (the accountable role is the Site reliability engineer).

## Rules it depends on

No catalog rule entry applies. It rests on the Product Development 6 decision and on the mode decided in the open register (pt-043).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 6 |

## Specification

[`../specifications/go-live-readiness-check.feature`](../specifications/go-live-readiness-check.feature)

## Contract

[`../contracts/go-live-readiness-check.md`](../contracts/go-live-readiness-check.md) (draft)

## Open questions

1. **Approver role:** still a Proposal. The accountable role (pt-044) was answered on 9 December 2026: the Site reliability engineer.
2. **The approved requirements are not written**, so until they are the check runs against the team's own recorded targets (Product Development 6). Where the targets are recorded is open (see Reliability monitoring, open question 2).
3. **Realization** is for the Technical Team's Component sourcing to propose.
