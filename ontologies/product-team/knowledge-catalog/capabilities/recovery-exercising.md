---
id: pt:catalog/capability/recovery-exercising
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/recovery-exercising]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/knowledge-graph/graph.yaml
  - pt:catalog/capability/backup-and-restore-operation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-043)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-047)
---

# Recovery exercising

Rehearsing the product's recovery from backup and from loss of service, and recording whether it met the approved requirements. In the journey "Establishing the product's production environment" it carries out the first recovery rehearsal (stage 4, "Set-up of backups and the first recovery rehearsal"), once Backup and restore operation has set up the backups.

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`). The domain map gives the subdomain "Site reliability engineering: keeping the product reliable, and handling incidents with Business Support's security operations where security is involved. SRE also provides the team's own product-development sandboxes, its non-production environments for development and testing."

The graph relates the capability to three other subdomains:

- **DevOps** (Product Team, same domain, which shares a model): source of the backups and the restore procedure ([Backup and restore operation](backup-and-restore-operation.md)).
- **Enterprise risk** (Management Team): destination of the product's recovery results for the corporate continuity plan, as a report and never a gate (fourth open register, mgmt4-056 row 3: SRE to Enterprise risk, `mgmt:capability/corporate-continuity-planning`; the row is for the cartographer to draw).
- **Reliability & observability practices** (Technical Team): source of recovery exercise practices. The context-map row "SRE | observability practices & tooling | Into the Product Team" is to become "reliability and observability practices & tooling" and carries recovery practice (Delivery Practices & Tooling 1).

The Management graph also relates `mgmt:capability/backup-and-recovery-requirements-approval` to SRE: "fulfilment of the approved requirements for its product".

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Site reliability engineer (`pt:role/site-reliability-engineer`).
- **Contributing:** Delivery engineer (`pt:role/delivery-engineer`): backups and the restore procedure under test.
- **Named on journey stages, without a graph edge to the capability:** Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`, Management Team; "Assuring backup and recovery", stage 8, "Report to corporate continuity").

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Rehearsals can be scripted and run by AI; a role confirms the recorded result against the approved requirements."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- A product is about to serve its first customers, and its backups are set up (`pt:journey/production-environment-establishment`, stage 4).
- Approved requirements newly apply, the corporate continuity plan or an incident shows they need revising, or the product changes in a way that affects recovery (`pt:journey/backup-and-recovery-assurance`, stages 6 and 7).

How often recovery is rehearsed otherwise is not recorded.

## Ends when

- The result of a rehearsal, whether recovery met the approved requirements, has been recorded and confirmed by the Site reliability engineer (graph mode reason; stage 7 of `pt:journey/backup-and-recovery-assurance`, "Recording of whether recovery met the requirements").
- A result that did not meet the requirements stands as a shortfall; correcting it is stage 9 of the assurance journey (Backup and restore operation), not this capability.

The assurance journey's outcome says recovery results are "passed to Enterprise risk"; they go there from SRE as a report, never a gate (fourth open register, mgmt4-056 row 3; open question 2).

## Exceptions

Settled by a recorded decision or the context map:

- **The requirements are approved elsewhere.** The team meets the approved backup and recovery requirements (domain map, Decisions from review, "Who owns the product's AI agent in production?"); Standards approves them (graph).
- **The Technical Team runs nothing for the team** (context map, section 4): it supplies practice and tooling, and the rehearsal is the team's.
- **Collecting the corporate plan's results is not here.** Exercising the corporate continuity plan sits in Enterprise risk (`mgmt:capability/continuity-plan-exercising`, graph).
- **No go-live without a passed rehearsal.** Before first customers, a go-live readiness check in SRE requires a passed recovery rehearsal and working monitoring; until backup and recovery requirements are approved, the rehearsal is confirmed against the team's own recorded targets (decided 7 December 2026, Product Development 6).

Not settled; each is an open question:

- The approved requirements are not written; until they are, results are confirmed against the team's own recorded targets.
- Whether a rehearsal may touch production, or runs only in a non-production environment.

## Rules it depends on

No catalog rule entry applies. Recorded statements this capability rests on, which this entry does not turn into rules: the decision that the team meets the approved backup and recovery requirements; the Technical Team runs nothing for the team (context map, section 4). Confirmation of a result by the Site reliability engineer rests on the candidate mode only.

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 4, Set-up of backups and the first recovery rehearsal |
| `pt:journey/backup-and-recovery-assurance`, Assuring backup and recovery | 6, Rehearsal of recovery; 7, Recording of whether recovery met the requirements; 8, Report to corporate continuity (the SRE side of the report, beside the two Management capabilities on that stage; fifth open register, pt5-047) |

## Specification

[`../specifications/recovery-exercising.feature`](../specifications/recovery-exercising.feature)

## Contract

[`../contracts/recovery-exercising.md`](../contracts/recovery-exercising.md) (draft)

## Open questions

1. **A failed first rehearsal.** Settled on 7 December 2026 (Product Development 6): a product does not serve its first customers without a passed rehearsal and working monitoring, checked in a go-live readiness check in SRE, which is the capability [Go-live readiness check](go-live-readiness-check.md) (mode, provider and entry set in the open register, pt-042 and pt-043).
2. **Recovery results to Enterprise risk.** Settled (fourth open register, mgmt4-056 row 3, agreed by `mgmt-risk-compliance`, `mgmt-shared-operations` and this domain): a row SRE to Enterprise risk carries the results of the team's recovery tests to `mgmt:capability/corporate-continuity-planning`, a report and never a gate, in both teams' maps. Stage 8 of the assurance journey uses this capability (fifth open register, pt5-047, 11 December 2026). Still open: its cross-domain contract and event id (pt5-030).
3. **The approved requirements are not written** (see [Backup and restore operation](backup-and-restore-operation.md), open question 1).
4. **Whether a rehearsal may touch production.** A restore overwrites production data and needs the Delivery engineer's approval (Backup and restore operation); whether a rehearsal uses production, a copy or one of SRE's non-production environments is not recorded.
5. **How often recovery is rehearsed** outside the triggers above.
6. **Recovery from loss of service.** The graph description names it beside recovery from backup; no journey stage or scenario covers it yet.
7. **Whether the row "observability practices & tooling" carries recovery exercise practice** from the Technical Team. Settled (Delivery Practices & Tooling 1): it does, renamed "reliability and observability practices & tooling"; the context-map row is not yet renamed.
