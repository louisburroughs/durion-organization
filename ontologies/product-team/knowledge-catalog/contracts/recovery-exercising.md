---
id: pt:catalog/contract/recovery-exercising
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/recovery-exercising
graph_nodes: [pt:capability/recovery-exercising]
sources:
  - pt:catalog/capability/recovery-exercising
  - pt:catalog/specification/recovery-exercising
  - pt:catalog/capability/backup-and-restore-operation
  - pt:catalog/contract/backup-and-restore-operation
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-043)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
---

# Recovery exercising: capability contract

Promises the Product Team, and the parts of Durion that rely on its product's recovery, that every rehearsal's result is recorded as met or as a shortfall against the approved requirements only once the Site reliability engineer has confirmed it, and that the rehearsal is the team's own. Written for `pt:journey/production-environment-establishment`, stage 4; the assurance journey was read for its stages. The capability sits in **SRE** (`pt:subdomain/sre`). The roles named are accepted (approval round 4a); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A recorded backup and the restore procedure | That backups exist and how a restore is done | DevOps (`pt:catalog/contract/backup-and-restore-operation`, guarantee 1); Delivery engineer | no. The backed-up data may hold personal data; *Proposed:* whether a rehearsal uses it is open (open question 3) | always |
| The approved backup and recovery requirements | What recovery must meet | Standards, Management Team (graph): decided in Technical standards approval (`mgmt:capability/technical-standards-approval`) by Management Team consensus with the CTO's agreement, recorded there with its reasons (Shared Operations 1) | no | when approved. Not written yet (open question 2) |
| The team's own recorded recovery targets | What recovery must meet until requirements are approved | SRE; the team (Product Development 6) | no | while no requirements are approved |
| Recovery exercise practice and tooling | How to rehearse | Reliability & observability practices, Technical Team, on the row to SRE and DevOps renamed "reliability and observability practices & tooling", which carries recovery practice (Delivery Practices & Tooling 1; row "SRE \| reliability and observability practices & tooling (recovery, incident and capacity-planning practice); lessons from incidents back"). Backup and recovery requirements still travel the standards path | no | when it exists and the team chooses |
| The confirmation | That the Site reliability engineer confirms or does not accept the drafted result | Site reliability engineer | no | always, before a result is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A recorded recovery result | Whether the rehearsal met the approved requirements (or, until they are approved, the team's recorded targets), and any shortfall | SRE and the team; the Delivery engineer for a shortfall (same domain); the go-live readiness check in SRE (Product Development 6) | no |
| The team's recovery results, as a report | The results of the team's recovery tests, for the corporate continuity plan: whether the product's rehearsed recovery met the approved backup and recovery requirements | Enterprise risk, Management Team (`mgmt:capability/corporate-continuity-planning`), on the row "SRE to Enterprise risk" (fourth open register, mgmt4-056 row 3; stage 8 of `pt:journey/backup-and-recovery-assurance`). A report, never a gate | no |

## Preconditions

1. Before a rehearsal of recovery from backup: the product's backups are set up and recorded (scenario "A rehearsal's result stands only once the Site reliability engineer confirms it"; made true by `pt:capability/backup-and-restore-operation`, guarantee 1).
2. Before a result is recorded: the Site reliability engineer has confirmed it against the approved requirements (scenarios "A rehearsal's result stands only once..." and "A drafted result that is not confirmed is not a recorded result"; graph mode reason).
3. Before a result is confirmed as met: the backup and recovery requirements have been approved in Standards, or, until they are, the team has recorded its own recovery targets (scenarios "A rehearsal's result stands only once..." and "Until requirements are approved, a rehearsal is confirmed against the team's own recorded targets"; Decisions from review; Product Development 6). No requirement is written yet (open question 2).

## Guarantees

1. A rehearsal's result is recorded only once the Site reliability engineer has confirmed it; a drafted result that is not confirmed is not a result (scenarios "A rehearsal's result stands only once the Site reliability engineer confirms it" and "A drafted result that is not confirmed is not a recorded result").
2. A rehearsal that did not meet the requirements is recorded as a shortfall, never as met, and the shortfall is available to the Delivery engineer for correction (scenario "A rehearsal that does not meet the requirements is recorded as a shortfall").
3. The rehearsal is the Product Team's; the Technical Team supplies practice and tooling and runs none (scenario "The Technical Team supplies the practice and the team runs the rehearsal").
4. It sets no requirement, *Proposed:* restores no production data on its own authority and corrects no shortfall itself (capability entry, Exceptions; `pt:catalog/contract/backup-and-restore-operation`, guarantee 2; no scenario).
5. A product does not serve its first customers until a rehearsal of its recovery has been recorded as met; the recorded result is what the go-live readiness check in SRE reads (scenario "A product does not serve its first customers without a passed recovery rehearsal"; Product Development 6).
6. The results of the team's recovery tests go to Enterprise risk (Management Team) for the corporate continuity plan, as a report and never a gate: nothing the team does waits on Enterprise risk (scenario "Recovery results are reported to Enterprise risk and are never a gate"; fourth open register, mgmt4-056 row 3, agreed by `mgmt-risk-compliance`, `mgmt-shared-operations` and `pt-product-development`).

It promises nothing about whether a rehearsal touches production or how often recovery is rehearsed.

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`, except those marked existing. No scenario covers the `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A rehearsal from backup is to run and no backup is recorded (precondition 1) | `pt.not-found.backup-not-found` | No rehearsal is run and no result recorded | Have backups set up in Backup and restore operation |
| A result is to be recorded and the Site reliability engineer has not confirmed it (precondition 2) | `pt.not-ready.recovery-result-not-confirmed` | No result is recorded (guarantee 1) | Take the drafted result to the Site reliability engineer |
| *Proposed.* The Site reliability engineer does not accept a drafted result | `pt.declined.recovery-result-not-accepted` | The draft does not stand | Run the rehearsal again or correct the draft |
| A result is to be confirmed and neither approved requirements nor the team's own recorded targets exist (precondition 3) | `pt.not-ready.backup-and-recovery-requirements-not-approved` | No result is recorded as met | Record the team's own recovery targets, or ask Standards for the approved requirements |
| *Proposed.* A recorded result is looked for and none exists | `pt.not-found.recovery-result-not-found` | Nothing is changed | Have recovery rehearsed |
| *Proposed.* It must be said whether a rehearsal may touch production | `pt.undecided.recovery-rehearsal-against-production` | Open; no production data is overwritten without the Delivery engineer's approval (Backup and restore operation, guarantee 2) | Stop and raise the open question (open question 3) |
| A product is to serve its first customers and no recovery rehearsal is recorded as met (guarantee 5) | `pt.not-ready.go-live-recovery-rehearsal-not-passed` | The product does not serve its first customers | Rehearse recovery and correct any shortfall |

## Rules enforced

No catalog rule entry. Preconditions 2 and 3 and guarantee 1 rest on the accepted entry, Product Development 6 and the Decisions from review row on meeting the approved requirements; guarantee 3 on the Product Team context map, section 4.

## Related capabilities

Edges within `pt:journey/production-environment-establishment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/recovery-exercising` | requires | `pt:capability/backup-and-restore-operation` | Precondition 1 holds only because Backup and restore operation has set up and recorded the backups (its guarantee 1) |
| `pt:capability/recovery-exercising` | precedes | `pt:capability/billing-integration-operation` | Stage 4 before stage 5. Mere order |

## Links

- Capability entry: [`../capabilities/recovery-exercising.md`](../capabilities/recovery-exercising.md)
- Specification: [`../specifications/recovery-exercising.feature`](../specifications/recovery-exercising.feature)
- Rules: none in the catalog.
- Decisions: Product Team domain map, Decisions from review, "Who owns the product's AI agent in production?" (approved backup and recovery requirements).
- Cross-domain contracts it relies on: [`sre-to-enterprise-risk-recovery-results.md`](sre-to-enterprise-risk-recovery-results.md) (draft; its id and the event `pt:event/recovery-exercising/recovery-results-reported` agreed by `mgmt-risk-compliance`, fifth open register, pt5-030) on the row SRE to Enterprise risk (mgmt4-056 row 3); and `tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling` (Technical Team) on the row "SRE | reliability and observability practices & tooling".

## Open questions

Question 4 was for the steward; the rest are parked.

1. **Recovery results to Enterprise risk.** Settled (fourth open register, mgmt4-056 row 3, 11 December 2026): SRE sends them to Enterprise risk (`mgmt:capability/corporate-continuity-planning`) as a report, never a gate (guarantee 6). `pt.undecided.recovery-results-to-enterprise-risk` is no longer cited. The cross-domain contract and its event id are agreed by `mgmt-risk-compliance`, which consumes the event (fifth open register, pt5-030); stage 8 of the assurance journey uses this capability (pt5-047).
2. **The approved requirements are not written.** Until they are, the team's own recorded targets are used (Product Development 6).
3. **Whether a rehearsal may touch production** or runs in a copy or a non-production environment.
4. **Whether a failed or missing first rehearsal stops the product going live.** Settled on 7 December 2026 (Product Development 6): yes; a go-live readiness check in SRE requires a passed recovery rehearsal and working monitoring. That check is the capability `pt:capability/go-live-readiness-check` (open register, pt-043; contract [`go-live-readiness-check.md`](go-live-readiness-check.md)).
5. **How often recovery is rehearsed**, and **recovery from loss of service**, which no scenario covers.
6. **Guarantee 4 has no scenario.**
