---
id: pt:catalog/contract/production-ai-agent-oversight
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/production-ai-agent-oversight
graph_nodes: [pt:capability/production-ai-agent-oversight]
sources:
  - pt:catalog/capability/production-ai-agent-oversight
  - pt:catalog/specification/production-ai-agent-oversight
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/records-disposal
  - bss:catalog/contract/legal-hold-handling
  - tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development other 17)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-036)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-047)
  - ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (Business Support runtime policies, The Board, 14 December 2026)
---

# Production AI agent oversight: capability contract

Promises the Product Team, Enterprise risk and whoever relies on Durion's records being kept by rule that the product's AI agent leaves a trail of its actions, that it is restricted only on the Site reliability engineer's approval, that its trail is disposed of only once the published period has passed and no legal hold covers it, and that the team reports its own agent's risk to Enterprise risk. Written for `bss:journey/retention-and-disposal-cycle`, stage 5 ("Disposal by each holder"); the capability's other journeys were read for inputs and triggers only. It sits in **SRE** (`pt:subdomain/sre`). Draft of a candidate capability; all roles are candidates and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agent's actions | What the product's AI agent did in production | The product's AI agent, through the trail and halt controls in the product (Product engineer, graph contributing edge) | no: record ids only, never names, contacts or request text (Business Support runtime policies, The Board, 14 December 2026) | always |
| A drafted change to the agent's controls | A restriction of the agent, or its restoration to service | SRE; drafted by AI or the Site reliability engineer | no | when the agent acts wrongly, or is to return to service |
| The approval | That the Site reliability engineer approves or declines a draft | Site reliability engineer | no | always, before a restriction, a restoration, a disposal or a report takes effect |
| The approved AI standards | What the agent's behaviour, autonomy and checks must meet | Standards (Management Team), on the Technical Team's proposal. Open: none is written; the rows land in Product engineering (open question 3) | no | Open |
| The published retention period | How long AI agent logs are kept | Records management & retention (`bss:capability/retention-schedule-management`). Open: no context-map row; none is published (open question 4) | no | for a disposal |
| Whether a legal hold covers the trail | That a hold covers entries, or that none does | Records management & retention (`bss:capability/legal-hold-handling`, guarantee 5). Open: no context-map row (open question 4) | no | for a disposal |
| A model change notice | That a model the agent uses changes or is ending | Automation & agent tooling (Technical Team), through Product engineering (`tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice`) | no | when a model changes |
| The corrected rule and the released tools | That the rule a halted agent acted on is corrected, and the corrected tools are released | Catalog stewardship & change control (correction); Release deployment, DevOps (release) (Product Development 5) | no | before a halted agent returns to full service |
| The Security incident responder's agreement | That the agent halted in a security incident may be restored to service | Security incident responder (`bss:role/security-incident-responder`), Security operations & incident response, Business Support Team (Data Management & Security 3) | no | before an agent halted in a security incident is restored |
| The Product engineer's agreement | That the agent halted outside a security incident may be restored to service | Product engineer (`pt:role/product-engineer`), Product engineering (third open register, R-35) | no | before an agent halted outside a security incident is restored |
| Agent evaluation tooling | Evaluation tooling fit for a new model, when offered | Automation & agent tooling, Technical Team, on its own context-map row to SRE and Product engineering (Product Development 5; row not yet in the context maps) | no | when the team chooses, for a model change |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The action trail | The recorded actions of the agent, as record ids | SRE; the Site reliability engineer and the Incident coordinator, under the access policy, de-identified before review | no: record ids only (Business Support runtime policies, The Board, 14 December 2026) |
| The agent's state | That the agent runs, is restricted or halted, as last approved | SRE; Product engineering | no |
| The disposal of trail entries | That entries past their published period, with no hold, have been disposed of. Agent-log entries are disposed of here, not in `pt:capability/backup-and-restore-operation`, which covers trail entries only as part of a backup it disposes of (open register 2, pt2-047, Board answer 7). SRE deletes by age and records each disposal (Business Support runtime policies, The Board, 14 December 2026) | SRE | no: record ids only |
| Evidence of disposal | That disposal took place, of which entries, when | Records management & retention (`bss:capability/records-disposal`; open register 2, pt2-047). What the evidence holds is open (open question 5) | no |
| The report of the agent's risk | The risk the team's own AI agent carries, reported as an event (an AI-agent incident, customer data loss, an emergency) | Enterprise risk (Management Team), through [`sre-to-enterprise-risk-risk-from-own-ai-agents`](sre-to-enterprise-risk-risk-from-own-ai-agents.md) | no |
| The periodic agent-risk input | The risk the team's own AI agent carries, as a periodic input to the team's risk report (open register, pt-029) | Project management, for `pt:capability/team-risk-reporting`, on the row "SRE -> Project management: Periodic AI-agent risk" (open register pt-029) and the edge `precedes` `pt:capability/team-risk-reporting` (open register 2, pt2-036) | no |
| Agent activity | The agreed security events from what the agent did, forwarded by the team as holder, for security watch | Security monitoring, Business Support Team (Product Development other 18; Data Management & Security 1: each holder sends agreed security events). Open: which events are agreed, and how they reach Security monitoring, are Business Support's to decide; no context-map row yet | no: drawn from a trail of record ids only (Business Support runtime policies, The Board, 14 December 2026) |

## Preconditions

1. Before a restriction or a restoration takes effect: the Site reliability engineer has approved it (scenario "A restriction of the agent takes effect only once the Site reliability engineer has approved it"; graph candidate mode). For a restoration after a halt in a security incident, the Security incident responder has also agreed (precondition 6); after any other halt, the Product engineer (`pt:role/product-engineer`) has also agreed (third open register, R-35, pt3-075, 10 December 2026; precondition 7).
7. Before an agent halted outside a security incident is restored to service: the Product engineer has agreed (scenario "An agent halted outside a security incident is restored only once the Product engineer has agreed"; third open register, R-35, pt3-075, 10 December 2026; *draft*).
6. Before an agent halted in a security incident is restored to service: the Security incident responder has agreed (scenario "An agent halted in a security incident is restored only once the Security incident responder agrees"; Data Management & Security 3).
5. Before a halted agent returns to full service: the rule it acted on has been corrected and the corrected tools have been released; until then it may run restricted, on the Site reliability engineer's approval (scenarios "A halted agent returns to full service only once its rule is corrected and the tools are released" and "A corrected agent returns to full service"; Product Development 5 and other 17).
2. Before a disposal: the retention schedule publishes a period for AI agent logs and it has passed (scenario "Trail entries are disposed of only once their published period has passed and no hold covers them"; made true by `bss:capability/retention-schedule-management`). The periods are decided (decision logs 13 months; allowed request text 30 days; security-incident logs their own period, at least 2 years; Business Support runtime policies, The Board, 14 December 2026) but not yet in the published schedule.
3. Before a disposal: no legal hold covers the entries (same scenario; made true by the check in `bss:capability/legal-hold-handling`).
4. Before a disposal or a report takes effect: the Site reliability engineer has approved it (scenarios "Trail entries are disposed of ..." and "The team reports its own agent's risk to Enterprise risk"; graph candidate mode).

## Guarantees

1. Every action the agent takes in production is recorded in its action trail, available to the Site reliability engineer (scenario "The agent's actions in production are kept in its action trail"). An entry holds record ids only, never names, contacts or request text; the trail stays under the access policy, the retention periods and de-identification before review (same scenario; Business Support runtime policies, The Board, 14 December 2026).
2. A drafted restriction never takes effect before the Site reliability engineer has approved it; a declined draft does not stand (scenario "A restriction of the agent takes effect only once the Site reliability engineer has approved it").
3. Trail entries are disposed of only once their published period has passed, no hold covers them and the Site reliability engineer has approved (scenario "Trail entries are disposed of only once their published period has passed and no hold covers them"). Agent-log entries are disposed of in this capability at the end of their retention period; `pt:capability/backup-and-restore-operation` covers them only as part of a backup it disposes of, and evidence of disposal goes to `bss:capability/records-disposal` (scenario "Agent-log entries are disposed of in AI agent oversight, not in backup operation"; open register 2, pt2-047, Board answer 7). SRE deletes by age and records each disposal (Business Support runtime policies, The Board, 14 December 2026).
4. No entry is disposed of while a legal hold covers it: deletion is paused for the hold (scenario "A legal hold keeps the agent's action trail"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`; Business Support runtime policies, The Board, 14 December 2026).
5. No entry is disposed of on an assumed period; the need for a period is raised with Records management & retention (`bss:catalog/contract/records-disposal`, guarantee 4; no scenario of its own).
6. The team's own event report of its agent's risk (an AI-agent incident, customer data loss, an emergency) goes to Enterprise risk on the Site reliability engineer's approval; the Technical Team's watch on model providers does not replace it (scenario "The team reports its own agent's risk to Enterprise risk"; `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, point 3).
7. It corrects no catalog rule, watches no model provider, sets no retention period and places or lifts no legal hold (capability entry, Exceptions; no scenario).
8. A halted agent never returns to full service before its rule is corrected and the corrected tools are released; meanwhile it runs restricted or stays halted (scenarios "A halted agent returns to full service only once its rule is corrected and the tools are released" and "A corrected agent returns to full service"; Product Development 5).
9. In a security incident the team's own halt control stops the agent first, before Identity & access management suspends its identity once triage confirms the incident; the team restores the agent only once the Security incident responder agrees (scenario "An agent halted in a security incident is restored only once the Security incident responder agrees"; Data Management & Security 3).
10. The agreed security events from the agent's activity are forwarded to Security monitoring; the trail itself is recorded by the Technical Team's trail tooling in the product (Data Management & Security 1; Product Development other 18; no scenario of its own).
11. The AI-agent risk joins the team's periodic risk report as a periodic input sent through Project management on the Site reliability engineer's approval; an event keeps its own route to Enterprise risk (guarantee 6) (scenario "The agent's risk joins the team's periodic risk report"; open register, pt-029). The team's report is quarterly, sent within 15 working days of quarter end by the Work coordinator with SRE contributing, lists AI agent risk among its contents, and is never a gate on work (third open register, P-32, mgmt3-076, and R-26, R-34, 10 December 2026). The input is made for each quarterly report.
12. An agent halted outside a security incident is restored to service only once the Site reliability engineer has approved and the Product engineer has agreed (scenario "An agent halted outside a security incident is restored only once the Product engineer has agreed"; precondition 7; third open register, R-35; *draft*).

It promises nothing about when the agent halts automatically, or what an event report of the agent's risk contains (open questions 2 and 6).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A restriction, restoration, disposal or report is to take effect and the Site reliability engineer has not approved it (preconditions 1 and 4) | `pt.not-ready.agent-control-change-not-approved` | The agent, its trail and the register are unchanged (guarantees 2, 3 and 6) | Take the draft to the Site reliability engineer |
| The Site reliability engineer declines a draft | `pt.declined.agent-control-change-not-accepted` | The draft does not stand | Change the draft and propose it again |
| A draft is looked for and none exists | `pt.not-found.agent-control-change-not-found` | Nothing is changed | Have it drafted |
| The action trail is looked for and holds nothing for the period or action asked about | `pt.not-found.agent-action-trail-not-found` | Nothing is changed | Check the period; if actions are missing from the trail, treat it as a product incident |
| It must be said which wrong actions halt the agent with no approval | `pt.undecided.agent-automatic-halt-rules` | Open; no halt is defined here | Stop and raise the open question (open question 2) |
| A halted agent is to return to full service before its rule is corrected and the corrected tools are released (precondition 5) | `pt.not-ready.agent-correction-not-released` | The agent stays halted or runs restricted (guarantee 8) | Correct the rule through Catalog stewardship & change control and release the tools |
| An agent halted in a security incident is to be restored and the Security incident responder has not agreed (precondition 6) | `pt.not-ready.agent-control-change-not-approved` (existing) | The agent stays halted or restricted (guarantee 9) | Ask Security operations & incident response for the Security incident responder's agreement |
| An agent halted outside a security incident is to be restored and the Product engineer has not agreed (precondition 7) | `pt.not-ready.agent-control-change-not-approved` (existing) | The agent stays halted or restricted (guarantee 12) | Ask the Product engineer for agreement |
| The agent's behaviour must be checked against the AI standards and none is written | `pt.undecided.approved-standards-not-written` (existing) | Open | Stop and raise the open question with Standards (open question 3) |
| The published period has not passed for the entries (precondition 2) | `pt.not-ready.product-records-retention-period-not-passed` | The entries are kept (guarantee 3) | Wait |
| A legal hold covers the entries (precondition 3) | `pt.declined.product-records-under-legal-hold` | The entries are kept while the hold applies (guarantee 4) | Wait for Records management & retention to lift the hold |
| No period is yet published in the schedule for the kind of agent-log entry (the periods are decided, precondition 2) | `pt.undecided.product-records-retention-period` | Nothing is disposed of (guarantee 5) | Stop and raise the open question with Records management & retention |
| The schedule is to reach SRE and no context-map row carries it | `bss.undecided.retention-schedule-handover-message` (existing) | Open; nothing is disposed of on an unrecorded link | Stop and raise the open question (open question 4) |
| Evidence of disposal is to be returned | `bss.undecided.disposal-evidence-from-holder` (existing) | Open | Stop and raise the open question (open question 5) |
| It must be said what an event report of the agent's risk to Enterprise risk contains, or when it is sent (the periodic input is settled by P-32, guarantee 11) | `pt.undecided.agent-risk-report-content` (to narrow to the event report, third open register) | No event report is sent on an assumed content | Stop and raise the open question (open question 6) |
| The capability is asked to correct the catalog rule an agent acted on | `pt.not-permitted.agent-rule-corrected-in-catalog-stewardship` | No rule is changed here (guarantee 7) | Take it to Catalog stewardship & change control |

## Rules enforced

- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`: guarantee 6 (the team reports its own agent's risk), and the input "The approved AI standards".
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: preconditions 2 and 3, guarantees 3 to 5 and the last part of 7.
- `tech:catalog/policy/model-providers-watched-in-automation-agent-tooling`: guarantees 6 and 7 (the watch is not done here and does not replace the team's report).
- Preconditions 1 and 4 and guarantee 2 rest on the graph's candidate mode, not on a catalog rule.

## Related capabilities

Edges within `bss:journey/retention-and-disposal-cycle` only. The `parallel_with` edge to `pt:capability/live-product-maintenance` is reported in the [Live product maintenance contract](live-product-maintenance.md).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/production-ai-agent-oversight` | requires | `bss:capability/retention-schedule-management` | Precondition 2: a disposal rests on the published period |
| `pt:capability/production-ai-agent-oversight` | requires | `bss:capability/legal-hold-handling` | Precondition 3: that no hold covers the entries comes from the check (stage 4 before stage 5) |
| `pt:capability/production-ai-agent-oversight` | precedes | `pt:capability/team-risk-reporting` | Guarantee 11: "An input to the team's risk report." (basis FINAL-SET pt-029; open register 2, pt2-036; now in the graph) |

Not reported: an edge with `bss:capability/records-disposal` (stages 3, 5 and 6), for the same reason as in the Live product maintenance contract.

## Links

- Capability entry: [`../capabilities/production-ai-agent-oversight.md`](../capabilities/production-ai-agent-oversight.md)
- Specification: [`../specifications/production-ai-agent-oversight.feature`](../specifications/production-ai-agent-oversight.feature)
- Rules: [`team-owns-and-oversees-its-own-ai-agent`](../policies/team-owns-and-oversees-its-own-ai-agent.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), [`model-providers-watched-in-automation-agent-tooling`](../../../technical/knowledge-catalog/policies/model-providers-watched-in-automation-agent-tooling.md)
- Decisions: Product Team domain map, Decisions from review, "Who owns the product's AI agent in production?", "How far do legal holds and the retention schedule reach?", "Who watches the risk from AI agents ...?".
- Cross-domain contracts it relies on: [`sre-to-enterprise-risk-risk-from-own-ai-agents`](sre-to-enterprise-risk-risk-from-own-ai-agents.md) (written in this run); `tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice`.

## Open questions

Question 1 is for the steward; the rest are parked.

1. Who agrees the agent's return to service after a halt (journey gap, `pt:journey/ai-agent-misbehaviour`, stage 5). Product Development 5 (7 December 2026) settles what must be in place first (precondition 5); it names no approver beyond the Site reliability engineer of precondition 1. Data Management & Security 3 settles it for a halt in a security incident: the Security incident responder agrees (precondition 6). Settled for any other halt (third open register, R-35, pt3-075, 10 December 2026): the Product engineer agrees (precondition 7). `pt.undecided.agent-return-to-service-approver` is retired; the gap on stage 5 of `pt:journey/ai-agent-misbehaviour` is for the steward (add the Product engineer to the stage's roles).
2. Which wrong actions halt the agent automatically, with no approval; no rule is written.
3. The AI standards are not written, and the rows that carry standards land in Product engineering, not SRE.
4. No context-map row carries the retention schedule to SRE. Legal hold notices are settled: Legal hold handling notifies every holder, with a list of holders per team (Business Support Data Management & Security 14; open register, bss-059), so SRE, as the holder of agent logs, is told; `bss.undecided.legal-hold-notice-handover-message` is no longer cited here (open register 2, confirmation 16; its retirement is for `bss-data-management-security` and `bss-legal`). Whether a row is drawn for it is the cartographer's.
5. What evidence of disposal is returned is not described. Where agent logs are disposed of is decided (open register 2, pt2-047: here, with evidence to `bss:capability/records-disposal`), and so are their periods and that each disposal is recorded (Business Support runtime policies, The Board, 14 December 2026); the periods are not yet in the published schedule.
6. What an agent risk report contains, how often it is sent and which role sends it. Settled for the periodic input (third open register, P-32 and R-26, 10 December 2026): the team's quarterly report lists AI agent risk; the Work coordinator sends it and SRE contributes (guarantee 11). Still open for the event report to Enterprise risk (guarantee 6), so `pt.undecided.agent-risk-report-content` stays, narrowed to it.
7. Settled (Business Support runtime policies, The Board, 14 December 2026): the trail holds record ids only, never names, contacts or request text, under the access policy, the retention periods and de-identification before review (guarantee 1).
8. No context-map row links SRE with Catalog stewardship & change control for the correction of a rule an agent acted on.
9. Outside law on AI systems and their logs (US federal and the states involved; Canada): no source in the RAG.
