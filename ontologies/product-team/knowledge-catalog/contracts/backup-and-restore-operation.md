---
id: pt:catalog/contract/backup-and-restore-operation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/backup-and-restore-operation
graph_nodes: [pt:capability/backup-and-restore-operation]
sources:
  - pt:catalog/capability/backup-and-restore-operation
  - pt:catalog/specification/backup-and-restore-operation
  - pt:catalog/contract/production-infrastructure-operation
  - pt:catalog/contract/customer-environment-closure
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-047)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (P-53; pt4-059)
---

# Backup and restore operation: capability contract

Promises the Product Team, its customers' data and the teams that rely on its recovery that production data and configuration are backed up on schedule to the approved requirements, that production data is overwritten by a restore only on the accountable role's approval, and that backups and the other product records held in production are kept and disposed of to the retention schedule, after a fresh check for legal holds, and never while a legal hold covers them (open register, bss-039). Written for `pt:journey/production-environment-establishment`, stage 4; the capability's other journeys were read for inputs and triggers. The capability sits in **DevOps** (`pt:subdomain/devops`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Production running | The product's production data and configuration to back up | DevOps (`pt:catalog/contract/production-infrastructure-operation`, guarantee 1) | yes: customer data may include personal data. Held in DevOps, in the product | always |
| The approved backup and recovery requirements | What a backup must meet | Standards, Management Team, proposed by Technical standards (graph): decided in Technical standards approval (`mgmt:capability/technical-standards-approval`) by Management Team consensus with the CTO's agreement, the decision recorded there with its reasons (Shared Operations 1). No context-map row ends in DevOps | no | always. Open: not written (open question 1) |
| A need to restore | That data or configuration is to be restored, and from which backup | DevOps; SRE when it leads recovery in an incident or a customer data loss (graph) | yes, when the data restored is customer data | when a restore is needed |
| The approval | That the Delivery engineer approves or declines the drafted restore | Delivery engineer | no | always, before a restore takes effect |
| The retention schedule and legal holds | How long backups are kept, and which data a hold covers | Records management & retention, Business Support Team (graph; no context-map row to DevOps) | no | always, before a backup is disposed of |
| Business Support's help in a non-breach data loss | Help to restore customer data | Data governance & stewardship; Privacy & data protection when personal data is involved (context-map rows end in SRE) | no | when customer data is lost without a breach |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A recorded backup | That a backup of production data and configuration exists, when it was taken and whether it ran | DevOps; SRE for recovery exercising (same domain) | the backup itself: yes, customer data; the record of it: no |
| A restore that took effect | That data or configuration was restored from a backup, on approval | DevOps; SRE | no. The restored data stays in the product |
| A backup disposed of | That a backup past its retention and under no hold was disposed of | DevOps. Open: whether Records management & retention is told (`bss` policy, open question 3) | no |
| Product records held in production, disposed of | That records of a kind held in production, past the published period and under no hold at the time of disposal, were disposed of (open register, bss-039) | DevOps. Open: evidence to Records management & retention (open question 7) | no (kinds of record only) |

## Preconditions

1. Before backups are taken: the product's production is running (scenario "Backups of production run on schedule to the approved requirements"; made true by `pt:capability/production-infrastructure-operation`, guarantee 1).
2. Before a backup is recorded as meeting the requirements: the backup and recovery requirements have been approved in Standards (same scenario; Decisions from review). None is written (open question 1).
3. Before a restore takes effect: the Delivery engineer has approved it (scenario "A restore takes effect only once the Delivery engineer has approved it"; graph mode reason).
4. Before a backup is disposed of: its retention has passed and no legal hold covers it (scenario "A backup under a legal hold is kept"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
5. Before product records held in production are disposed of: the published period for their kind has passed and a check for legal holds made at the time of disposal shows no hold covers them (scenarios "Product records held in production are disposed of here to the schedule after a fresh hold check", "A hold found by the fresh check keeps the records"; open register, bss-039).

## Guarantees

1. Backups of production data and configuration run on schedule and each is recorded (scenario "Backups of production run on schedule to the approved requirements").
2. Production data is never overwritten by a restore before the Delivery engineer has approved it; a declined restore does not take effect (scenario "A restore takes effect only once the Delivery engineer has approved it").
3. In a customer data loss without a breach, data is restored from backup as far as the backups allow, with Data governance & stewardship's help, and Privacy & data protection's when personal data is involved (scenario "Customer data lost without a breach is restored with Business Support's help"; Decisions from review).
4. A backup covered by a legal hold is kept; backups are disposed of only to the retention schedule (scenario "A backup under a legal hold is kept").
5. It sets no backup and recovery requirement, holds no break-glass access and reports nothing to Enterprise risk itself; the report after a non-breach data loss is SRE's (capability entry, Exceptions; no scenario).
6. Product records held in production are disposed of here, to the schedule and only after a fresh check for legal holds; nothing is disposed of on an assumed period; a closed customer's data is not disposed of here but in Customer environment closure (scenarios "Product records held in production are disposed of here to the schedule after a fresh hold check", "A hold found by the fresh check keeps the records", "Nothing is disposed of on an assumed period", "A closed customer's data is not disposed of here"; open register, bss-039).
7. Entries in the AI agent's action trail are not disposed of here: they are disposed of in `pt:capability/production-ai-agent-oversight` (SRE) at the end of their retention period; this capability covers trail entries only as part of a backup it disposes of (scenario "Agent-log entries are disposed of in AI agent oversight, not here"; open register 2, pt2-047, Board answer 7).
8. **P-53's disposal method, stated once for every disposal of product records** (the team's own records past their period, a retired product's, and a closed customer's, which Customer environment closure cites from here). Records are deleted from production. Backups expire on their normal schedule, with key destruction where it is allowed. A vendor holding the records deletes them and confirms in writing. A disposal record with no record content is kept: the class of record, the store, the date, the method, the legal-hold check and the role. The legal-hold check is made against Records management & retention's holds at the time of disposal, and the record names that check. Periods follow the retention schedule; `bss:capability/records-disposal` remains where the rule comes from, not where the deletion is done (scenario "Disposal follows P-53's method and leaves a content-free record"; P-53, draft; deletion so records cannot be read and a checked vendor are supported for consumer-report data by `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`, finding 2; needs evidence on backups expiring normally and on the disposal record as proof, where no federal rule was found and states and provinces are not checked; fourth open register, pt4-059 option A, with `bss-data-management-security`'s condition).
9. **A restore does not bring disposed records back.** After a restore from a backup taken before a disposal, the records disposed of since that backup was taken are disposed of again, by guarantee 8's method, before the restore is recorded as having taken effect. The disposal records kept under guarantee 8 (class, store, date) are how those records are found (scenario "A restore does not bring back records disposed of after the backup was taken"; fifth open register, pt5-062 option A).

It promises nothing about what the requirements say, how often backups run, how long they are kept or how fast a restore completes, or what happens while the provider holding them is unavailable.

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`, except those marked existing. No scenario covers the `undecided` or `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Backups are to be set up and production is not running (precondition 1) | `pt.not-ready.production-not-established` | No backup is recorded | Have production provided in Production infrastructure operation |
| A backup is to be checked against the requirements and none has been approved (precondition 2) | `pt.not-ready.backup-and-recovery-requirements-not-approved` | Backups may run; none is recorded as meeting the requirements | Ask Standards for the approved requirements |
| A restore is to take effect and the Delivery engineer has not approved it (precondition 3) | `pt.not-ready.restore-not-approved` | Production data is not overwritten (guarantee 2) | Take the drafted restore to the Delivery engineer |
| The Delivery engineer declines a drafted restore | `pt.declined.restore-not-accepted` | Production data is unchanged | Change the draft and propose it again |
| A restore is asked for from a backup that does not exist | `pt.not-found.backup-not-found` | Nothing is restored | Choose another backup; if none exists, treat it as a product incident |
| A backup is to be disposed of and a legal hold covers it (precondition 4) | `pt.declined.backup-under-legal-hold` | The backup is kept (guarantee 4) | Wait for Records management & retention to lift the hold |
| A backup is to be disposed of and the retention schedule sets no period for it | `pt.undecided.backup-retention-period` | The backup is kept | Stop and raise the open question with Records management & retention |
| Product records held in production are to be disposed of and the published period has not passed (precondition 5) | `pt.not-ready.product-records-retention-period-not-passed` (existing) | The records are kept | Wait |
| Product records held in production are to be disposed of and a hold found by the fresh check covers them (precondition 5) | `pt.declined.product-records-under-legal-hold` (existing) | The records are kept while the hold applies | Wait for Records management & retention to lift the hold |
| Product records held in production are to be disposed of and no period is published for their kind | `pt.undecided.product-records-retention-period` (existing) | Nothing is disposed of | Stop and raise the open question with Records management & retention |
| The cloud or technology provider holding the backups is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` (existing) | No backup or restore is recorded as done | Try again; a failing product is handled as a product incident |
| It must be said who approves a restore when SRE leads recovery in an incident | `pt.undecided.restore-approver-in-incident` | Open; no restore takes effect without an approval | Stop and raise the open question (open question 4) |

## Rules enforced

- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 4 and guarantee 4 (the team, as holder, keeps and disposes of its backups to the schedule and suspends disposal under a hold).
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 5 (no break-glass access here).
- Preconditions 2 and 3 and guarantee 2 rest on the Decisions from review row on meeting the approved requirements and on the candidate mode in the graph.
- Guarantee 8 states P-53 (Product Team `decisions-steward-survey.md`, P-53, draft policy; partly supported by `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`, finding 2; needs evidence on backups expiring normally and on the disposal record as proof), placed here by pt4-059 option A (fourth open register, 11 December 2026). No catalog policy entry holds P-53 yet.

## Related capabilities

Edges within `pt:journey/production-environment-establishment` only. The edge to Recovery exercising is reported in [its contract](recovery-exercising.md).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/backup-and-restore-operation` | requires | `pt:capability/production-infrastructure-operation` | Precondition 1 holds only because Production infrastructure operation has production running (its guarantee 1) |
| `pt:capability/reliability-monitoring` | precedes | `pt:capability/backup-and-restore-operation` | Stage 3 before stage 4. Mere order |
| `pt:capability/backup-and-restore-operation` | requires | `bss:capability/retention-schedule-management` | Outside this journey: disposal of product records held in production, backups included, rests on the published retention period (open register, FINAL-SET bss-039) |
| `pt:capability/backup-and-restore-operation` | requires | `bss:capability/legal-hold-handling` | Outside this journey: disposal follows a fresh check for legal holds (open register, FINAL-SET bss-039) |

## Links

- Capability entry: [`../capabilities/backup-and-restore-operation.md`](../capabilities/backup-and-restore-operation.md)
- Specification: [`../specifications/backup-and-restore-operation.feature`](../specifications/backup-and-restore-operation.feature)
- Rules: [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), [`emergency-access-not-held-in-identity-access-management`](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md)
- Decisions: Product Team domain map, Decisions from review: "Who owns the product's AI agent in production?" (approved backup and recovery requirements); "How far do legal holds and the retention schedule reach?"; the three rows on customer data lost or corrupted without a security breach.
- Cross-domain contracts it relies on: none written. No context-map row carries the approved requirements or the retention schedule to DevOps; the rows for Business Support's help in a non-breach data loss end in SRE.

## Open questions

Question 1 is for the steward; the rest are parked.

1. **The approved backup and recovery requirements are not written**, and whether a product may go live before they are approved is not recorded. Would change the outcome of stage 4 and precondition 2.
2. **Deletion from backups** when a customer's data is to be deleted. Settled (fourth open register, pt4-059 option A): P-53's method is stated once here (guarantee 8); backups expire on their schedule. `pt.undecided.deletion-from-backups` is no longer cited. A restore from a backup taken before a disposal does not bring disposed records back: they are disposed of again before the restore is recorded as taken effect (guarantee 9; fifth open register, pt5-062 option A, 11 December 2026). Whether the law requires proof of disposal is evidence (pt5-082).
3. **No retention period for backups.**
4. **Who approves a restore** when SRE leads recovery in an incident or a customer data loss.
5. **No context-map rows** to DevOps for the requirements and the retention schedule.
6. **Guarantee 5 has no scenario.**
7. **Disposal of other product records** (open register, bss-039): the disposal method is now P-53's (guarantee 8); whether the disposal record goes to Records management & retention as evidence, and how the schedule and hold notices reach DevOps, are not recorded; outside law on deleting customer data (US federal and the states involved; Canada) is not in the RAG.
