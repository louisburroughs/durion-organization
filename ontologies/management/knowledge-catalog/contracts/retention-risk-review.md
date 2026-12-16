---
id: mgmt:catalog/contract/retention-risk-review
status: accepted
steward: mgmt:role/reward-and-retention-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/retention-risk-review
graph_nodes: [mgmt:capability/retention-risk-review]
sources:
  - mgmt:catalog/capability/retention-risk-review
  - mgmt:catalog/specification/retention-risk-review
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/policy/published-roles-and-base-pay
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - pt:catalog/policy/team-selects-its-own-members
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - mgmt:catalog/contract/engagement-measurement
  - mgmt:catalog/contract/exit-feedback-collection
  - mgmt:catalog/contract/aggregate-people-risk-reporting
  - mgmt:catalog/contract/pay-and-reward-decisions
  - tech:catalog/contract/advancement-and-transfer-reporting
  - tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 11)
---

# Retention risk review: capability contract

Promises the capabilities that decide retention actions that what reaches them from a retention-risk review has been approved by a person and decides nothing for them; promises aggregate people-risk reporting that retention-risk trends arrive in aggregate; and promises every employee, and a ready member the Technical Team reports, that nothing about one person leaves Human Resources and no team is required to select anybody. It states no law: the RAG holds no source. The grouping of inputs and outputs, and the term "compiled retention-risk review", are *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What calls for a review | An engagement survey or review point, or a rise in departures (`mgmt:journey/engagement-and-retention-review`, trigger); Enterprise risk's reporting cycle or a people-risk signal that cannot wait (`mgmt:journey/people-risk-reporting`, trigger); a Technical Team report of ready members long unselected (`tech:journey/unselected-ready-member`, stage 5) | Reward and retention specialist (Talent retention); Organizational well-being; Advancement & transfer pathways (Technical Team) | no | always |
| Engagement signals | Engagement signals, in aggregate only, from anonymous surveys (engagement measurement contract, output "Engagement signals shared with retention"; steward survey Human Resources 17) | Organizational well-being (Well-being and safety coordinator) | no, while aggregate | *Proposed:* Open: which signals a review must draw on (entry, open question 5) |
| *Proposed.* Exit feedback | The reasons people gave for leaving, as recorded (exit feedback collection contract, first output) | Exit feedback collection, same subdomain; held in Talent retention | yes | Open (entry, open question 5) |
| Ready members long unselected | That ready members have remained unselected for a long time, from an approved report, as counts: members are named only when employment changes (steward survey Human Resources 9; Technical Talent Development 5) | Advancement & transfer pathways (Technical Team), reported by the Talent pathway steward, on the context-map row "Advancement and transfer outcomes"; held in Talent retention once received | no | when the review is called for by the Technical Team's report |
| *Proposed.* Anonymised coaching patterns | Patterns only, never coaching content, after a privacy check (`mgmt:journey/engagement-and-retention-review`, stage 3; steward survey Human Resources 17) | Business Support (Coaching & Advice). Open: no context-map row carries them to Talent retention (entry, open question 5) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The compiled retention-risk review, awaiting approval | Where people may leave and what might keep them, compiled; it passes nothing on. *Proposed term* | Reward and retention specialist; held in Talent retention | Open: yes if it draws on exit feedback |
| The approved retention-risk review, with suggested actions | Retention risks known in aggregate, and suggested actions (`mgmt:journey/engagement-and-retention-review`, outcome) | Where retention actions are decided: Pay and reward decisions (Talent retention); Well-being programmes and Benefits programme design (Organizational well-being) | Open, as above; only between Human Resources subdomains |
| Retention-risk trends | Trends in attrition and in the risk of losing people, in aggregate (Management glossary) | Aggregate people-risk reporting (Organizational well-being; Well-being and safety coordinator) | no |
| *Proposed.* That a compiled review was not approved, and why | The outcome of the review. *Proposed shape* | Talent retention; the Well-being and safety coordinator | no |

## Preconditions

1. A review is called for, by one of the triggers in the first input ("An approved review makes retention risks known and passes on suggested actions"; "A report of a ready member long unselected is reviewed without requiring any team to select"; journey triggers).
2. *Proposed.* At least one signal to review is available: engagement signals have been shared with Talent retention (`mgmt:catalog/contract/engagement-measurement`, guarantee 1), exit feedback has been recorded (`mgmt:catalog/contract/exit-feedback-collection`, guarantee 1), or an approved report of ready members long unselected has reached Talent retention (`tech:catalog/contract/advancement-and-transfer-reporting`, guarantees 1 and 4). Open: which a review must draw on (entry, open question 5).
3. *Proposed.* For anything to be passed on: a person holding the Reward and retention specialist role has approved the compiled review ("Nothing from a compiled review is passed on until a person has approved it"; graph mode).

## Guarantees

1. An approved review makes known, in aggregate, where people may leave, and passes its suggested actions to where retention actions are decided ("An approved review makes retention risks known and passes on suggested actions"; `mgmt:journey/engagement-and-retention-review`, stages 4 and 5).
2. *Proposed.* Nothing from a compiled review is passed on until a person holding the Reward and retention specialist role has approved it; an AI agent may compile and never approves ("Nothing from a compiled review is passed on until a person has approved it"; graph mode reason).
3. The review decides no action: no pay, reward, benefit or programme changes because of it; any pay and reward decision is made in Pay and reward decisions, within the published pay rates ("The review suggests actions and decides none"; `mgmt:catalog/policy/published-roles-and-base-pay`).
4. Retention-risk trends are passed to aggregate people-risk reporting only in aggregate, never about one person ("Retention-risk trends leave Talent retention only in aggregate"; `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`, point 1; Management glossary).
5. No fact about one person that the review uses or produces leaves Human Resources, whoever asks (same scenario; Management domain map, "Personal data stays inside this domain"; policy, point 2).
6. A review of ready members long unselected requires no team to select a member and decides no advancement or transfer; the member remains a member of the Technical Team until a team selects the member ("A report of a ready member long unselected is reviewed without requiring any team to select"; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`; `pt:catalog/policy/team-selects-its-own-members`; `tech:catalog/contract/advancement-and-transfer-reporting`, guarantee 5).
7. Nothing a member said in coaching is taken into a review (same scenario; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
8. A report of a ready member long unselected is answered by one of three responses only: the report is noted, a suggestion is made, or action is taken within the published pay rates ("The response to a ready member long unselected is noting, a suggestion, or action within published rates"; steward survey Human Resources 17).
9. Engagement signals are used in aggregate only, and coaching patterns only after a privacy check (steward survey Human Resources 17). Anonymised coaching patterns are bound by `mgmt:catalog/policy/people-risk-reported-in-aggregate-only` (point 4) as well as by Business Support's rule on what may be shared as a pattern (steward survey Coaching & Advice 11).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A review is to be compiled and no signal is available (precondition 2) | `mgmt.not-ready.retention-risk-signals-not-available` | No review is compiled; the absence is not a finding that there is no retention risk | Asks for engagement signals to be gathered, or waits for exit feedback or the Technical Team's report |
| *Proposed.* Something from a review is to be passed on and no person has approved it | `mgmt.not-ready.retention-risk-review-not-approved` | Nothing is passed on (guarantee 2) | Puts the compiled review to the Reward and retention specialist |
| *Proposed.* The Reward and retention specialist declines the compiled review | `mgmt.declined.retention-risk-review-not-accepted` | The compiled review does not stand and nothing from it is passed on; the reason is recorded without naming a person | Compiles the review again without what was objected to |
| *Proposed.* A review is asked for and none is held for what is asked | `mgmt.not-found.retention-risk-review-not-found` | Nothing is returned; the absence is not a finding that there is no retention risk. *Proposed shape*; no scenario covers it | Checks what is asked for |
| Anything about one person from a review is asked for from outside Human Resources | `mgmt.not-permitted.individual-retention-risk-requested` | Nothing about the person is returned (guarantee 5) | Asks for retention-risk trends in aggregate |
| The review is asked to decide pay, reward, a benefit or a programme, or to have a ready member selected, placed or moved | `mgmt.declined.outside-retention-risk-review` | Nothing changes (guarantees 3 and 6) | Pay and reward decisions, Well-being programmes or Benefits programme design decide; the receiving team selects |
| A group is so small that a retention-risk trend could point to one person | `mgmt.not-permitted.fact-identifies-a-person` (existing; replaces `mgmt.undecided.people-risk-aggregation-level`, second confirmation cycle, Q-044, 10 December 2026) | No trend for that group is passed on as it stands (guarantee 4): the group is merged with another or withheld, and the reason is given (Risk & Compliance 7) | Merges or withholds the group. A group of fewer than 5 people is too small (third open register, P-15) |
| *Proposed.* The Technical Team, or another team, asks what came of a review | `mgmt.undecided.retention-risk-findings-to-a-team` | Nothing is passed to the team | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`: guarantees 4, 5 and 9 (anonymised patterns, point 4); the small-group error (`mgmt.not-permitted.fact-identifies-a-person`).
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 3 (the review sets no pay).
- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team` and `pt:catalog/policy/team-selects-its-own-members`: guarantee 6 and the `declined` error.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 7.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 5.

## Related capabilities

Edges to other capabilities of `tech:journey/unselected-ready-member`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`) | triggers | Retention risk review | The approved report of ready members long unselected starts the review (Technical journey map, "Leads to: Management Team: retention risk review"; reporting contract, third output, to Talent retention). Not `requires`: the review also starts from engagement signals in other journeys |
| Individual management coaching (`bss:capability/individual-management-coaching`) | precedes | Retention risk review | Order only: stage 4 before stage 5. Nothing from coaching reaches the review (guarantee 7) |
| Retention risk review | precedes | Pay and reward decisions (`mgmt:capability/pay-and-reward-decisions`) | Stage 4 before stage 5 of `mgmt:journey/engagement-and-retention-review` (Management journey map); the review suggests and decides no pay (guarantee 3) |
| Retention risk review | precedes | Well-being programmes (`mgmt:capability/well-being-programmes`) | Stage 4 before stage 5 of `mgmt:journey/engagement-and-retention-review` (Management journey map); order only |
| Retention risk review | precedes | Benefits programme design (`mgmt:capability/benefits-programme-design`) | Stage 4 before stage 5 of `mgmt:journey/engagement-and-retention-review` (Management journey map); order only |
| Retention risk review | precedes | Aggregate people-risk reporting (`mgmt:capability/aggregate-people-risk-reporting`) | Its retention-risk trends are an input of aggregate people-risk reporting (that contract's inputs; Management glossary, Retention-risk trends); not `requires`, since the report can be made from other signals |

No edge to Transfer candidate availability, Development planning, Readiness review or Advancement criteria definition: they reach the review only through the report.

Also shown by the sources and reported in the run notes, from the other two journeys: Engagement measurement and Exit feedback collection `precede` the review (`mgmt:journey/engagement-and-retention-review`, stages 1 and 2 before 4; not `requires`, since either is enough for precondition 2); the review `precedes` Pay and reward decisions, Well-being programmes and Benefits programme design (stage 4 before 5; the review decides none of them); the review `precedes` Aggregate people-risk reporting (its retention-risk trends are an input there; not `requires`, since that report can be made from other signals).

## Links

- Capability entry: [`../capabilities/retention-risk-review.md`](../capabilities/retention-risk-review.md)
- Specification: [`../specifications/retention-risk-review.feature`](../specifications/retention-risk-review.feature)
- Rules: [`../policies/people-risk-reported-in-aggregate-only.md`](../policies/people-risk-reported-in-aggregate-only.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`transfer-needs-selection-by-the-receiving-team`](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team), [`team-selects-its-own-members`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team), [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support)
- Decisions: steward survey Human Resources 9 and 17; second open register, Confirmation 16; third open register, P-15. Management domain map, Talent retention row.
- Cross-domain contracts it relies on: [`advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes`](../../../technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md) (Technical Team, draft; exposes "Ready members long unselected"). Every other hand-over here stays inside Human Resources (shared kernel); none needs a cross-domain contract.

## Open questions

1. Settled (guarantee 8; steward survey Human Resources 17). `mgmt.undecided.response-to-long-unselected-member` and `mgmt.undecided.engagement-signals-shared-within-human-resources` are no longer used here.
2. *Settled (steward survey Human Resources 9; Technical Talent Development 5):* the report of ready members long unselected counts and names nobody, so the fourth input carries no personal data and no member is identified from it; `mgmt.undecided.individual-or-aggregate-outcome` is no longer used here (second open register, Confirmation 16, 10 December 2026). The "Personal data" column of the first two outputs still turns on exit feedback, which is named.
3. Whether anything goes back to the Technical Team (entry, open question 3). No output is written for it.
4. Which signals a review must draw on, and whether anonymised coaching patterns reach Talent retention on any row (entry, open question 5): preconditions 2 and the last input are open.
5. What a review contains, how often, how long it is kept and who may read it (entry, open question 7).
6. Outside evidence is missing (entry, open question 9); see the run notes.
