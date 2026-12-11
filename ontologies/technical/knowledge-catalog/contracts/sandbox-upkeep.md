---
id: tech:catalog/contract/sandbox-upkeep
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/sandbox-upkeep
graph_nodes: [tech:capability/sandbox-upkeep]
sources:
  - tech:catalog/capability/sandbox-upkeep
  - tech:catalog/specification/sandbox-upkeep
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/non-production-isolation
  - bss:catalog/contract/retention-schedule-management
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-047)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-71, P-76, P-78)
---

# Sandbox upkeep: capability contract

Promises the Technical Team's roles who work in its tools-development sandboxes, and the Sandbox steward who reviews the work afterwards, that a sandbox in use is kept usable and current, that a sandbox no longer needed (in this journey, one kept for agent tooling the team has retired) is retired, that nothing in production or in a Product Team's sandbox is touched, and that no record a sandbox holds is disposed of against a legal hold or before its published retention period has passed. The name "the retired sandbox" is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The provisioned sandbox, for isolation and upkeep | That a sandbox exists and is to be kept usable and current | Tools-development sandboxes (Sandbox provisioning), inside the subdomain | no | always |
| Notice that a sandbox is no longer needed | That an experiment has ended, or, in this journey, that the Technical Team agreed to retire a piece of agent tooling or a generator and withdrew it from the register, so the sandboxes kept for it are no longer needed | Technology researcher (graph, contributing role). In this journey: Consensus decisions & escalation and Reusable frameworks & components; open, no context-map row carries it (entry, open question 3) | no | for retirement |
| The published retention period | How long a kind of record held in the sandbox is kept and when it is disposed of. For a retired sandbox's records The Board set the periods: write-ups while their item is in the register plus one year, agent logs 90 days, a legal hold overriding both (P-71, tech3-054, 10 December 2026; needs evidence) | Records management & retention (Business Support Team), which holds the schedule. Open: no context-map row carries it to the Technical Team (entry, open question 4); periods for other kinds of record are not set (entry, open question 5) | no | when the sandbox holds records |
| A legal hold | That a legal hold covers a record the sandbox holds | Records management & retention (Business Support Team). Open: no context-map row (entry, open question 4) | no | when there is one |
| The limits of unattended upkeep | Within which limits AI may update and retire a sandbox with no person present: security patches and minor updates, rebuilds from the recorded definition, and retirement of a sandbox idle for 30 days with nothing linked, all within a monthly spending cap, reviewed by a person afterwards | Set by The Board (P-76, tech3-059, 10 December 2026; sandbox policy, point 5), the content Experimentation & Innovation 1 left to be agreed. The figure of the monthly spending cap is not decided (entry, open question 2) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The kept sandbox | That a sandbox in use is usable and current | The role working in it; Technology research & experiments (context-map row "sandboxes for experiments") | no |
| The retired sandbox | That a sandbox no longer needed is retired | Sandbox steward; Tools-development sandboxes. To the roles of the journey's other stages in other domains: open, no context-map row (entry, open question 3) | no |
| The record of upkeep | What was updated or retired, and what was kept because of a hold or a period, for the Sandbox steward's review afterwards | Sandbox steward (`tech:role/sandbox-steward`); held in Tools-development sandboxes | no |
| Records still to be kept | The records a retiring sandbox held that are under a hold or within their period | The record store in Tools-development sandboxes (`tech:subdomain/tools-development-sandboxes`), under the retention schedule of Records management & retention (steward survey decision, Experimentation & Innovation 1; open register, tech-047). The store is read-only, readable only by the Sandbox steward and the role that made the record, every read logged (The Board, P-71) | no |

No input or output is personal data. No customer or personal data enters a tools-development sandbox (The Board, P-78; sandbox policy, point 4).

## Preconditions

1. The sandbox is a tools-development sandbox of the Technical Team, provisioned by Sandbox provisioning: neither a production system nor a Product Team's product-development sandbox (`tech:catalog/contract/sandbox-provisioning`, guarantee 1; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
2. For keeping a sandbox up: the sandbox is in use (`tech:journey/sandbox-lifecycle`, stage 5; scenario "A sandbox in use is kept usable and current, and the Sandbox steward reviews it afterwards", Given).
3. For retiring a sandbox: the sandbox is no longer needed; in this journey, the Technical Team has agreed to retire the tooling and it has been withdrawn from the register (stages 2 and 3; scenario "The sandboxes kept for retired agent tooling are retired", Given). Open: how the notice arrives (entry, open question 3). Or, for an unattended retirement: the sandbox has been idle for 30 days with nothing linked to it (The Board, P-76).
4. For disposing of a record the sandbox holds: a period is set for its kind, the period has passed, and no legal hold covers the record (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, point 2; scenarios "A record under a legal hold is not disposed of when its sandbox is retired" and "A record is kept until the published retention period for its kind has passed"). Periods are set for write-ups and agent logs of a retired sandbox (The Board, P-71; needs evidence); for other kinds, not yet.
5. An unattended action is one of those The Board allowed (security patches and minor updates, a rebuild from the recorded definition, retirement of a sandbox idle 30 days with nothing linked) and stays within the monthly spending cap (graph mode reason, "within set limits"; steward survey decision, Experimentation & Innovation 1; The Board, P-76, tech3-059, 10 December 2026). Not yet true for the cap: no figure is set (entry, open question 2).

## Guarantees

1. A sandbox in use stays usable and current, and the Sandbox steward can review afterwards what was done to it ("A sandbox in use is kept usable and current, and the Sandbox steward reviews it afterwards").
2. A sandbox no longer needed for retired agent tooling is retired, and the Sandbox steward can review afterwards what was retired ("The sandboxes kept for retired agent tooling are retired").
3. Nothing in production, and no Product Team's product-development sandbox or product, is changed or retired ("Retiring a sandbox changes nothing outside the Technical Team's own sandboxes").
4. A record covered by a legal hold is not disposed of while the hold applies ("A record under a legal hold is not disposed of when its sandbox is retired").
5. A record is not disposed of before the published retention period for its kind has passed ("A record is kept until the published retention period for its kind has passed").
6. Where no period is published for a kind of record a sandbox holds, nothing is disposed of on an assumed period (`bss:catalog/contract/retention-schedule-management`, Error behaviour, "the holder disposes of nothing on an assumed period"; no scenario of this specification states it).
7. When a sandbox is retired, records still to be kept are moved to the record store in Tools-development sandboxes, under the retention schedule of Records management & retention, before the sandbox is reported as retired; nothing still to be kept is lost with the sandbox ("Records still to be kept move to the record store in Tools-development sandboxes when their sandbox is retired"; steward survey decision, Experimentation & Innovation 1; open register, tech-047). The store is read-only, readable only by the Sandbox steward and the role that made the record, and every read is logged; write-ups are kept while their item is in the register plus one year, agent logs 90 days, and a legal hold overrides both ("Records of a retired sandbox are kept read-only for the set periods"; The Board, P-71, tech3-054; needs evidence).
8. With no person present, only security patches and minor updates, rebuilds from the recorded definition, and the retirement of a sandbox idle for 30 days with nothing linked are done, all within the monthly spending cap; anything else is done by a person, and a person reviews the unattended work afterwards ("Unattended upkeep stays inside the limits The Board set"; same decision; The Board, P-76, tech3-059).

Not promised, because nothing recorded supports it: how often a sandbox is updated or what "current" means (entry, open question 7); that retirement waits for migration help to adopters to end (entry, open question 6); that Records management & retention learns what was disposed of.

## Error behaviour

Codes marked new are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A sandbox to keep up or retire is not known | `tech.not-found.sandbox-not-found` (existing) | Nothing changes | States which sandbox |
| The environment to keep up or retire is a production system or a Product Team's product-development sandbox | `tech.declined.not-a-tools-development-sandbox` (existing) | Nothing is changed or retired; guarantee 3 holds | A Product Team keeps its own sandboxes; nothing of the Technical Team's runs in production |
| An update would connect the sandbox to a production system or a Product Team's sandbox | `tech.declined.sandbox-connection-to-production` (existing) | The update is not made; guarantee 3 holds | Keeps the sandbox isolated (Non-production isolation) |
| A sandbox is to be retired and no notice says it is no longer needed | `tech.not-ready.sandbox-still-needed` (new) | The sandbox is not retired | Waits for the notice (an experiment's end, or the tooling's agreed retirement and withdrawal) |
| The notice that a sandbox is no longer needed comes from another domain, and no hand-over carries it | `tech.undecided.sandbox-retirement-notice-path` (new) | The sandbox is not retired on an assumed notice | Stops and raises the open question (entry, open question 3) |
| A record the sandbox holds is covered by a legal hold | `bss.declined.records-under-legal-hold` (existing) | The record is not disposed of (guarantee 4) | Waits for Records management & retention to lift the hold |
| The published period for a record has not yet passed | `bss.not-ready.retention-period-not-passed` (existing) | The record is not disposed of (guarantee 5) | Waits |
| No period is set for a kind of record the sandbox holds other than write-ups and agent logs | `tech.undecided.sandbox-record-retention-period` (narrowed, P-71) | The record is kept; nothing is disposed of on an assumed period (guarantee 6) | Stops and raises the open question with Records management & retention (entry, open questions 4 and 5) |
| An action is to run with no person present and it is not one The Board allowed (a major version change, a new outside service, any data import, retiring a sandbox still in use or not idle 30 days, or anything else), or it would go over the monthly spending cap | `tech.declined.upkeep-outside-unattended-limits` (new, P-76) | Nothing is done unattended (guarantee 8) | A person does it, or decides not to |
| Upkeep is to run unattended and no figure is set for the monthly spending cap | `tech.undecided.sandbox-upkeep-limits-not-set` (narrowed, P-76) | Nothing is updated or retired with no person present (guarantee 8) | Stops and raises the open question: the cap's figure (entry, open question 2) |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 1, guarantee 3, and the errors `tech.declined.not-a-tools-development-sandbox` and `tech.declined.sandbox-connection-to-production`.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 4, guarantees 4 to 6, and the errors `bss.declined.records-under-legal-hold`, `bss.not-ready.retention-period-not-passed` and `tech.undecided.sandbox-record-retention-period`. Tools-development sandboxes is the holder that carries the rule out; the schedule is set in Records management & retention.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-tooling-retirement` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | precedes | Sandbox upkeep | Order only: the tooling is withdrawn from the register at stage 3 and its sandboxes are retired at stage 5. Not `requires`: the register's contract has no guarantee that records a withdrawal, and how the notice reaches this capability is open |
| Technology transfer support (`tech:capability/technology-transfer-support`) | precedes | Sandbox upkeep | Order only: migration help is stage 4, retirement stage 5. No source says retirement waits for the help to end (entry, open question 6) |
| Adoption support (`tech:capability/adoption-support`) | precedes | Sandbox upkeep | Order only, as above |
| Sandbox upkeep | parallel_with | Retention schedule management (`bss:capability/retention-schedule-management`) | Both are in stage 5, "Retirement of sandboxes and records". Not `requires`: no period is published for sandbox records and no context-map row carries the schedule to the Technical Team (entry, open question 4), so precondition 4 cannot yet be traced to it |

## Links

- Capability entry: [`../capabilities/sandbox-upkeep.md`](../capabilities/sandbox-upkeep.md)
- Specification: [`../specifications/sandbox-upkeep.feature`](../specifications/sandbox-upkeep.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, scope decision "Production operations"; Decisions from review, "Lab environments" and "How far do legal holds and the retention schedule reach?" (also in the Business Support and Management domain maps)
- Cross-domain contracts it relies on: none exists, and none was written. The only context-map row for this subdomain (to Technology research & experiments, "sandboxes for experiments") is inside one domain. The notice that agent tooling is retired (from Architecture & Standards or AI & Agent Engineering) and the retention schedule and legal holds (from Business Support's Records management & retention) cross a boundary with no context-map row (reported in the run notes). The capability contracts on the other side are [`recommendation-and-adoption-register`](recommendation-and-adoption-register.md) and [`retention-schedule-management`](../../../business-support/knowledge-catalog/contracts/retention-schedule-management.md).

## Open questions

1. Settled (open register, tech-047): the record store for records still to be kept sits in Tools-development sandboxes; guarantee 7 holds. The code `tech.undecided.sandbox-records-on-retirement` is no longer used here (see the run notes).
2. The limits of unattended upkeep (entry, open question 2): *decided* (The Board, P-76, tech3-059, 10 December 2026): patches and minor updates, rebuilds, and retirement of a sandbox idle 30 days with nothing linked, within a monthly spending cap, reviewed afterwards. Still open: the cap's figure (no figure is decided), so the AI-autonomous mode cannot run yet. Experimentation & Innovation 1 had the Technical Team agree the limits by consensus; The Board has now set their content, and the cap's figure is for the team's budget (round-1 Proposal; not decided).
3. How the notice that a sandbox is no longer needed arrives (entry, open question 3).
4. How the retention schedule and legal holds reach this subdomain (entry, open question 4).
5. Which contents of a sandbox are records (entry, open question 5): write-ups and agent logs are named (The Board, P-71); other kinds are not. P-71 needs evidence (US federal and state law, states unknown; Canadian federal and provincial law).
6. Whether retirement waits for migration help to end (entry, open question 6).
