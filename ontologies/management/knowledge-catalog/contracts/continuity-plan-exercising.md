---
id: mgmt:catalog/contract/continuity-plan-exercising
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/continuity-plan-exercising
graph_nodes: [mgmt:capability/continuity-plan-exercising]
sources:
  - mgmt:catalog/capability/continuity-plan-exercising
  - mgmt:catalog/specification/continuity-plan-exercising
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/contract/corporate-continuity-planning
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/contract/enterprise-risk-to-governance-risk-appetite-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-042)
---

# Continuity plan exercising: capability contract

Promises Corporate continuity planning and the Enterprise risk officer that what an exercise of the corporate continuity plan, or a declared emergency, showed is recorded against the plan last approved and fed back to them, by the people who would act and without revising the plan, declaring anything or taking over a team's own review. Written for `mgmt:journey/cross-team-emergency`, stage 7. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The corporate continuity plan | The plan as last approved | Enterprise risk (`mgmt:capability/corporate-continuity-planning`; same subdomain) | no | always |
| An exercise scenario | The disruption to be rehearsed, prepared from the plan | Continuity and emergency coordinator. *Proposed:* AI may prepare it. Open: how often and which scenarios (entry, open question 3) | no | for an exercise |
| What the people who took part observed | What worked and what did not when the plan was rehearsed | The people who would act in the disruption; Workplace technology & support for emergency access and corporate systems (graph). *Proposed:* Open: no context-map row from Workplace technology & support (entry, open question 4) | no; roles only (steward survey Risk & Compliance 7) | for an exercise |
| The record of a declared emergency and its binding decisions | What was declared and decided, and which teams it bound | Enterprise risk (`mgmt:capability/emergency-declaration-and-coordination`, guarantees 2 and 6; same subdomain) | Open, as that contract (its open question 7) | in `mgmt:journey/cross-team-emergency`, stage 7 |
| *Proposed.* A team's post-incident review findings | What a team's own review of the incident found, as the team gives it | Product Team SRE; Business Support Security operations & incident response (journey stage 7). Open: no context-map row (entry, open question 4) | Open | when the team shares them |
| A Product Team's recovery results | Whether a product's recovery met the approved requirements | Product Teams, SRE (`pt:journey/backup-and-recovery-assurance`, stage 8), on the row SRE to Enterprise risk, a report and never a gate (fourth open register, mgmt4-056, row 3) | no | when reported |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Exercise findings | What an exercise, or a declared emergency, showed about the plan, recorded against the plan last approved | Corporate continuity planning (same subdomain; its input "What exercises of the plan showed") | no; roles only (steward survey Risk & Compliance 7) |
| Findings for risk reporting | The same findings | Enterprise risk officer, for risk reporting; Governance only through risk appetite reporting (context-map row; `enterprise-risk-to-governance-risk-appetite-reporting`) | no |

## Preconditions

1. *Proposed.* A corporate continuity plan has been approved and stands (`mgmt:catalog/contract/corporate-continuity-planning`, guarantee 1; scenario "No exercise of the corporate plan is held when no plan has been approved").
2. For what a declared emergency showed: the emergency has been declared and recorded in Enterprise risk with its binding decisions (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantees 2 and 6; scenario "What a declared emergency showed reaches the continuity plan and the teams keep their reviews", Given). It must also have been closed: the binding decisions are reviewed afterwards (steward survey Risk & Compliance 1; `mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9).
3. *Proposed.* For reading findings: findings have been recorded.

## Guarantees

1. What an exercise showed is recorded against the plan last approved and passed to Corporate continuity planning as an input; the plan last approved still stands until a revision is approved there ("What an exercise shows is fed back to the plan without revising it"; corporate continuity planning contract, guarantees 1 and 2).
2. The findings reach the Enterprise risk officer for risk reporting; Governance receives them only through risk appetite reporting ("Exercise findings reach risk reporting"; graph edges; *Keeping the corporate continuity plan ready*, stage 5).
3. *Proposed.* The exercise is held by the people who would act in the disruption; an AI agent may prepare scenarios and write up findings, never with no person ("What an exercise shows is fed back to the plan without revising it"; graph mode reason, a candidate).
4. An exercise declares no emergency and decides nothing; emergency access used in it is held and used in Workplace technology & support (`mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`, points 1 to 3 and 5). No scenario: it follows from where those responsibilities sit.
5. What a declared emergency showed is recorded and fed back as exercise findings are, and each team's post-incident review remains the team's, taken as given and neither held nor approved here ("What a declared emergency showed reaches the continuity plan and the teams keep their reviews"; journey outcome and stage 7 gap).
6. No product's own recovery is rehearsed in the corporate exercise ("A product's own recovery is not rehearsed in the corporate exercise"; `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`, point 2).
7. *Proposed.* Nothing is invented where how often the plan is exercised, its scenarios or the place of a corporate emergency review is not recorded: the work stops on the open question (entry, open questions 1, 3 and 4).
8. Findings, and every continuity input taken from them, name responsibilities only, never a person (steward survey Risk & Compliance 7). No scenario yet.
9. What a declared emergency showed is recorded only once the emergency is closed, since its binding decisions are reviewed afterwards (steward survey Risk & Compliance 1). No scenario yet.

## Error behaviour

All codes are *new*, proposed in this run's notes, except where marked existing.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An exercise is asked for, or findings are to be recorded against the plan, and no plan has been approved | `mgmt.not-ready.continuity-plan-not-approved` (existing) | No exercise is held as an exercise of the corporate plan (precondition 1) | Takes the plan to approval in Corporate continuity planning |
| What a declared emergency showed is to be recorded and no such emergency is declared and recorded | `mgmt.not-found.declared-emergency-not-found` (existing) | Nothing is recorded (precondition 2) | Checks which emergency is meant |
| *Proposed.* Findings are asked for and none have been recorded | `mgmt.not-found.exercise-findings-not-found` | Nothing is returned as findings (precondition 3) | Has the exercise held, or the findings recorded |
| *Proposed.* An AI agent, or no person, is to hold the exercise or record its findings | `mgmt.not-permitted.exercise-only-by-the-people-who-would-act` | Nothing is held or recorded (guarantee 3) | Brings the exercise to the people who would act |
| An exercise or its findings is taken as a revision of the plan, a declaration of emergency or a use of emergency access outside Workplace technology & support | `mgmt.not-permitted.exercise-decides-nothing` | Nothing is revised, declared or used (guarantees 1 and 4) | Takes the matter to Corporate continuity planning, Emergency declaration and coordination or Workplace technology & support |
| A team's post-incident review is to be held, changed or approved here | `mgmt.not-permitted.team-post-incident-review-not-taken-over` | The team's review stands as the team gave it (guarantee 5) | Leaves the review to the team |
| A product's recovery is to be rehearsed in the corporate exercise | `mgmt.not-permitted.product-recovery-not-exercised-here` | Nothing is rehearsed for the product (guarantee 6) | Leaves it to the Product Team's recovery exercising |
| *Proposed.* How often the plan is exercised, or on which scenarios, is needed | `mgmt.undecided.exercise-schedule-and-scope-not-defined` | Nothing is assumed (guarantee 7) | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`: guarantee 6 (point 2); where the findings are held (points 1 and 3).
- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: guarantee 4 (points 1 to 3 and 5).
- Guarantee 3 rests on the graph's candidate mode; guarantee 5 on a candidate journey's outcome and recorded gap. Neither is a catalog rule.
- No external constraint is enforced: no law on exercising a continuity plan is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/cross-team-emergency`, only where the sources show them.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Continuity plan exercising | requires | Corporate continuity planning (`mgmt:capability/corporate-continuity-planning`) | Precondition 1 holds only because that capability produced an approved plan (its guarantee 1) |
| Continuity plan exercising | requires | Emergency declaration and coordination (`mgmt:capability/emergency-declaration-and-coordination`) | Precondition 2 holds only because that capability recorded the declared emergency and its binding decisions (its guarantees 2 and 6); stage 6 before stage 7 |
| Continuity plan exercising | parallel_with | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Both are used in stage 7; the journey outcome sends lessons to the plan and the register, and neither waits on the other |
| Continuity plan exercising | parallel_with | Post-incident review (Product Team, `pt:capability/post-incident-review`) | Both in stage 7; the team's review stays its own (guarantee 5). Not `requires`: no context-map row carries its findings to Enterprise risk |
| Continuity plan exercising | parallel_with | Post-incident review (Business Support Team, `bss:capability/post-incident-review`) | As above |

## Links

- Capability entry: [`../capabilities/continuity-plan-exercising.md`](../capabilities/continuity-plan-exercising.md)
- Specification: [`../specifications/continuity-plan-exercising.feature`](../specifications/continuity-plan-exercising.feature)
- Rules: [`../policies/corporate-continuity-plan-sits-in-enterprise-risk.md`](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md), [`../policies/cross-team-emergencies-declared-in-enterprise-risk.md`](../policies/cross-team-emergencies-declared-in-enterprise-risk.md)
- Decisions: Management domain map, Decisions from review: "Who owns business continuity?"; "Which Management subdomain declares and coordinates an emergency?"; "Who holds emergency (break-glass) access to critical accounts held by one person or one team?"
- Cross-domain contracts it relies on: [`enterprise-risk-to-governance-risk-appetite-reporting`](enterprise-risk-to-governance-risk-appetite-reporting.md) (the route by which Governance sees the findings; written for Risk appetite reporting, not changed here)

## Open questions

1. *Decided 10 December 2026 (second open register, mgmt2-042):* the review of a declared emergency's binding decisions sits in `mgmt:capability/emergency-declaration-and-coordination`, at stage 7; this capability carries the lessons for the plan.
2. *Decided (steward survey Risk & Compliance 1):* the review follows closure (precondition 2, guarantee 9). The refusal of a review before closure has no error code yet (steward-survey knock-on notes).
3. How often the plan is exercised and on which scenarios (entry, open question 3).
4. The teams' post-incident findings and Workplace technology & support's part in an exercise cross no context-map row (entry, open question 4). *Decided 11 December 2026 (fourth open register, mgmt4-056):* a Product Team's recovery results come on the row SRE to Enterprise risk, and `mgmt.undecided.continuity-input-link-not-agreed` is no longer raised here. Until they do, the post-incident review edges stay `parallel_with`.
5. *Decided (steward survey Risk & Compliance 7):* findings name responsibilities only (guarantee 8). The refusal of a finding that names a person has no error code yet (steward-survey knock-on notes).
6. Whether a law, insurer or customer contract requires exercising (entry, open question 6).
