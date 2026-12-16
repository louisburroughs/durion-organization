---
id: pt:catalog/contract/customer-data-loss-handling
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-data-loss-handling
graph_nodes: [pt:capability/customer-data-loss-handling]
sources:
  - pt:catalog/capability/customer-data-loss-handling
  - pt:catalog/specification/customer-data-loss-handling
  - pt:catalog/policy/team-handles-customer-data-loss-without-a-breach
  - pt:catalog/contract/backup-and-restore-operation
  - pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss
  - bss:catalog/contract/data-loss-recovery-support
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/contract/enterprise-risk-register
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 4)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-047)
---

# Customer data loss handling: capability contract

Promises the Product Team's customers and the Management Team that customer data lost or corrupted inside the product without a security breach is handled in the team, with Business Support's help, recovered as far as the backups allow, and that the actions taken are reported to Enterprise risk once a person has accepted the report. Written for `mgmt:journey/customer-data-loss-risk-report`, stages 1 and 2; the capability's Product Team journeys were read for inputs and triggers. The capability sits in **SRE** (`pt:subdomain/sre`). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The loss found | That customer data inside the product is lost or corrupted, and what is known of it | Incident response, SRE (same subdomain; `pt:journey/customer-data-loss`, "Comes from"); customer reports through Customer support (`pt:journey/incident-customer-communication`, stage 2) | *Proposed:* Open: the lost data may be personal data; it stays in the product | always |
| That no security breach is involved | The confirmation of the cause | Incident response with Security operations & incident response (`pt:journey/customer-data-loss`, stage 2; `bss:catalog/contract/data-loss-recovery-support`, input "The confirmation of the cause") | no | always; establishing what was affected may start before the cause is confirmed (Risk & Compliance 4) |
| Business Support's help | What was lost, whose it is and the state to restore it to; a draft account of actions taken | Data governance & stewardship, Business Support Team (row "SRE \| Help when customer data is lost or corrupted without a security breach \| Into the Product Team"; `bss:catalog/contract/data-loss-recovery-support`, Outputs) | no | always |
| Privacy & data protection's participation | The check whether the loss triggers a notification duty | Privacy & data protection, Business Support Team (row "SRE \| Help with a non-breach data loss when personal data is involved \| Into the Product Team") | no | when personal data is involved |
| A restore that took effect | That data was restored from a backup, on approval | Backup and restore operation, DevOps (`pt:catalog/contract/backup-and-restore-operation`, Outputs) | no | when data is restored |
| *Proposed.* The acceptance of the findings and the report | That the Site reliability engineer accepts or declines what was drafted | Site reliability engineer | no | always, before findings are established or the report is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| What was affected | The established extent of the loss, by kind of data and customer affected | SRE; Data governance & stewardship (as the report of the loss, `bss:catalog/contract/data-loss-recovery-support`, input "The report of the loss") | *Proposed:* Open: may identify affected customers (open question 3) |
| A need to restore | That data is to be restored, and from which backup | Backup and restore operation, DevOps (`pt:catalog/contract/backup-and-restore-operation`, input "A need to restore") | yes, when the data restored is customer data |
| *Proposed.* The affected customers to inform | Which customers are affected, for keeping them informed | Customer support. Open: no context-map row from SRE (open question 4) | yes: identifies customers. Held in SRE |
| The report of the actions taken | The event and the actions the team has taken, in the team's own terms | Enterprise risk, Management Team ([cross-domain contract](sre-to-enterprise-risk-report-of-actions-after-customer-data-loss.md)) | *Proposed:* Open: flagged yes until it is decided whether it may identify a customer (open question 1) |
| The handled loss | What happened and what was done | Post-incident review, SRE (same subdomain; `pt:journey/customer-data-loss`, stage 7) | *Proposed:* Open |

## Preconditions

1. Before the loss is handled here: customer data inside the product has been found lost or corrupted, and no security breach is known; establishing what was affected may start before the cause is confirmed (Risk & Compliance 4) (scenario "What was affected is established by the team with Business Support's help"; `pt:journey/customer-data-loss`, stage 2, made true in Incident response with Security operations).
2. *Proposed.* Before findings are recorded as established or the report is sent: the Site reliability engineer has accepted them (scenario "A report drafted by AI is not sent until a person has accepted it"; graph mode reason).

## Guarantees

1. The loss is handled in the team; Data governance & stewardship has been asked to help, and the Site reliability engineer is accountable for the findings (scenario "What was affected is established by the team with Business Support's help"; policy, points 1 and 2).
2. When personal data is involved, Privacy & data protection has been asked to join (scenario "Privacy & data protection joins when personal data is involved"; policy, point 2).
3. The data is recovered from backup as far as the backups allow, through a restore approved in Backup and restore operation; Business Support restores nothing (scenario "The team recovers the data from backup and Business Support restores nothing"; `pt:catalog/contract/backup-and-restore-operation`, guarantees 2 and 3; `bss:catalog/contract/data-loss-recovery-support`, guarantee 2).
4. The report of the actions taken goes to Enterprise risk in the team's own terms, and recording it there decides nothing about what the team did (scenario "The actions taken are reported to Enterprise risk in the team's own terms"; policy, point 3; `mgmt:catalog/contract/enterprise-risk-register`, guarantees 2, 6 and 7).
5. *Proposed.* No findings are recorded as established and no report is sent before the Site reliability engineer has accepted them (scenario "A report drafted by AI is not sent until a person has accepted it").
6. *Proposed.* It decides no notification duty and declares no emergency (policy, "What this entry does not say"; `pt:catalog/contract/incident-response`, guarantee 6; no scenario).
7. Once a security cause is found during handling, the case moves to Incident response, handled with Security operations, and this capability takes no further step on it; a first report already sent to Enterprise risk stands (third open register, pt3-047 `data-loss-security-cause-handling`, retired, 10 December 2026, with `mgmt-risk-compliance`'s and, in round 3, `bss-data-management-security`'s consent; scenario "A security cause found during handling moves the case to Incident response").
8. A first report goes to Enterprise risk as soon as the loss is known and a final report at the end; if a security cause is found later, Enterprise risk is still told (Risk & Compliance 4).

It promises nothing about how fast the data is recovered, what the report contains, or whether affected customers must be told.

## Error behaviour

No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A loss is looked for and none is recorded | `pt.not-found.customer-data-loss-not-found` | Nothing is changed | Check which loss is meant, or record it |
| *Proposed.* Findings are to be recorded as established, or the report sent, before the Site reliability engineer has accepted them (precondition 2) | `pt.not-ready.data-loss-findings-not-accepted` | Nothing is recorded as established or sent (guarantee 5) | Take the draft to the Site reliability engineer |
| *Proposed.* The Site reliability engineer declines drafted findings or a drafted report | `pt.declined.data-loss-draft-not-accepted` | The draft does not stand; nothing is sent | Change the draft and propose it again |
| A report would hold a fact about one person | `mgmt.not-permitted.individual-data-in-risk-reporting` (existing) | Nothing about the person is sent | Report the event and actions without it |
| *Proposed.* It must be said what the report contains, or whether it may identify a customer | `pt.undecided.data-loss-report-content` | The report is kept as drafted; nothing is added or sent on an assumption | Stop and raise the open question (open question 1) |
| *Proposed.* Affected customers are to be passed from SRE to Customer support and no context-map row carries them | `pt.undecided.incident-status-handover-not-agreed` | Nothing passes on an unrecorded link | Stop and raise the open question (open question 4) |
| *Proposed.* It must be known whether affected customers must be told, and on what terms | `pt.undecided.customer-notice-of-data-loss` | No notice is given or withheld on an assumed rule | Stop and raise the open question (open question 5) |
| *Proposed.* It must be said who approves a restore when SRE leads recovery | `pt.undecided.restore-approver-in-incident` (existing) | No restore takes effect without an approval | Stop and raise the open question |
| *Proposed.* A backup to restore from does not exist | `pt.not-found.backup-not-found` (existing) | Nothing is restored | Recover the data otherwise as far as possible and record it in the report |

## Rules enforced

- `pt:catalog/policy/team-handles-customer-data-loss-without-a-breach`: guarantees 1, 2 and 4 (points 1 to 3).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches the customer data and backups the team holds; shows in no precondition here (Backup and restore operation enforces it).
- Precondition 2 and guarantee 5 rest on the graph's candidate mode, not on a catalog rule.

## Related capabilities

Edges within `mgmt:journey/customer-data-loss-risk-report` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/customer-data-loss-handling` | triggers | `pt:capability/backup-and-restore-operation` | The need to restore it passes on starts a restore (that contract's input "A need to restore", from SRE when it leads recovery in a customer data loss); both in stage 1 |
| `pt:capability/customer-data-loss-handling` | triggers | `bss:capability/data-loss-recovery-support` | The report of the loss and the request for help make that contract's precondition 1 true; both in stage 1 |
| `pt:capability/customer-data-loss-handling` | triggers | `mgmt:capability/enterprise-risk-register` | The report of the actions taken makes that contract's precondition 1 true and is recorded under its guarantee 6; both in stage 2 |

## Links

- Capability entry: [`../capabilities/customer-data-loss-handling.md`](../capabilities/customer-data-loss-handling.md)
- Specification: [`../specifications/customer-data-loss-handling.feature`](../specifications/customer-data-loss-handling.feature)
- Rules: [`team-handles-customer-data-loss-without-a-breach`](../policies/team-handles-customer-data-loss-without-a-breach.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review, the three rows on customer data lost or corrupted without a security breach.
- Cross-domain contracts it relies on: [`sre-to-enterprise-risk-report-of-actions-after-customer-data-loss`](sre-to-enterprise-risk-report-of-actions-after-customer-data-loss.md) (written in this run; this team owns it). The two rows for Business Support's help into SRE have no cross-domain contract; Business Support owns what they expose.

## Open questions

Question 1 is for the steward; the rest are parked.

1. **What the report contains**, and whether it may identify a customer (when it is sent is settled: Risk & Compliance 4). Needs agreement from `mgmt-risk-compliance`.
3. **What the record of what was affected may hold about customers and people.**
4. **No context-map row** carries affected customers or updates from SRE to Customer support.
5. **Notice to affected customers:** whether it is owed depends on the customer contracts and on the US states (and, if relevant, Canadian provinces) involved; no source is in the RAG.
6. **Guarantee 6 has no scenario.**
