---
id: mgmt:catalog/contract/advancement-outcome-intake
status: accepted
steward: mgmt:role/reward-and-retention-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/advancement-outcome-intake
graph_nodes: [mgmt:capability/advancement-outcome-intake]
sources:
  - mgmt:catalog/capability/advancement-outcome-intake
  - mgmt:catalog/specification/advancement-outcome-intake
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/pay-and-reward-decisions
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
---

# Advancement outcome intake: capability contract

Promises Pay and reward decisions that every agreed move between teams (a Technical Team advancement or transfer, a member exchange, a rebuild, a move to the Management Team) reaches it as it was agreed, with the role the employee holds after it; and promises the teams and the member that intake decides nothing about the move or the pay, takes no move the member has not agreed to, and takes back a move withdrawn before it takes effect. It states no law: none that bears on this hand-over is in the RAG.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| An agreed move between teams | That an employee has advanced or moved, by name; only role-changing outcomes cross from the Technical Team by name (steward survey Human Resources 9): members are named only for advancement and transfer (Talent Development 5) | Advancement & transfer pathways (Technical Team), reported by the Talent pathway steward; for other moves, the teams' Membership & hiring (no context-map row yet); held in Talent retention once received | yes | always |
| The published role the employee holds after the move | Published role | The same source as the move | no | always (steward survey Human Resources 10) |
| *Proposed.* The team the employee has moved to | Which team selected the member | The same source as the move | no | when the move changes team |
| That the member agrees to the move | A fact about the member's consent | Open: the source is not named | yes | always (steward survey Human Resources 10) |
| That a move is withdrawn before it takes effect | A fact about the move | The same source as the move | yes | when a move is withdrawn |
| Other Technical Team outcomes, and a persistent mentor shortfall | Counts only, never names: outcomes that change no employment, and a mentor shortfall that persists, reported and not escalated (Talent Development 5) | Advancement & transfer pathways (Technical Team), in Advancement and transfer reporting | no | when reported. Open: where it is used (entry, open question 6) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The outcome, passed on | The advancement or transfer outcome as it was reported | Pay and reward decisions (Talent retention) | yes, when it is about an employee |
| *Proposed.* The outcome, for placement and workforce planning | Open: what is used, and whether about one employee or in aggregate (entry, open question 6) | People and pay framework steward (Talent acquisition) | Open |

## Preconditions

1. For a Technical Team advancement or transfer: the Technical Team has reported the outcome (`tech:capability/advancement-and-transfer-reporting`; context-map row "Technical Team, Talent retention, Advancement and transfer outcomes"; "An advancement outcome is taken into pay and reward decisions").
2. For a transfer outcome: a receiving team has selected the member (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`; "A transfer outcome is taken into pay and reward decisions"). Intake does not test this; it is true of any transfer outcome that is reported.
3. The member has agreed to the move ("A move the member has not agreed to is not taken in"; steward survey Human Resources 10).

## Guarantees

1. An outcome received at intake is passed into pay and reward decisions ("An advancement outcome is taken into pay and reward decisions"; "A transfer outcome is taken into pay and reward decisions").
2. The outcome is passed on as it was reported; the advancement or transfer is not decided again ("Intake passes the outcome on and decides nothing").
3. No pay and reward decision is made at intake; whatever pay follows is decided in Pay and reward decisions, within the published pay rates ("Intake passes the outcome on and decides nothing").
4. An outcome about an employee, once received, passes only between Human Resources subdomains ("An outcome about an employee stays inside Human Resources once received").
5. Every agreed move between teams is received here, whatever its kind: a Technical Team advancement or transfer, a member exchange, a rebuild of a team, or a move to the Management Team ("Every agreed move between teams is received at intake"; steward survey Human Resources 10).
6. Intake records the published role the employee holds after the move; pay changes only if the role does ("Pay changes only if the role does"; steward survey Human Resources 10).
7. A move withdrawn before it takes effect is not passed on, and what was passed on for it is withdrawn ("A move withdrawn before it takes effect is not passed on"; steward survey Human Resources 10).
8. A Technical Team transfer is taken in from Advancement and transfer reporting only; the member transfer hand-over sends no notice to the Management Team, and intake waits for no such notice. Outcomes that change no employment, and a persistent mentor shortfall, are received as counts and name nobody (Talent Development 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An outcome is to be passed on and none has been reported by the Technical Team | `mgmt.not-ready.advancement-or-transfer-outcome-not-reported` | Nothing is passed into pay and reward decisions (precondition 1) | Waits for, or asks for, the Technical Team's report |
| The move does not say which published role the employee holds after it | `mgmt.not-ready.role-after-move-not-stated` (new; second open register, Confirmation 16) | The move is not changed or completed at intake (guarantee 2); no pay change is passed on (guarantee 6) | Asks the source for the role. How a Technical Team skills level maps to a published role stays open (entry, open question 2) |
| The published role named in the outcome is not a published role | `mgmt.not-found.role-not-published` | Raised in Pay and reward decisions, not here; intake passes the outcome on as reported (guarantee 2) | See the pay and reward decisions contract |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 3 (intake sets no pay; pay stays the published rate, decided elsewhere).
- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: precondition 2 and guarantee 2 (intake does not reopen a transfer).
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Advancement outcome intake | triggers | Pay and reward decisions (`mgmt:capability/pay-and-reward-decisions`) | Receipt of an outcome starts the pay and reward decision that follows it (`mgmt:journey/pay-change-after-advancement`, trigger and stages 1 and 2; graph description) |

Also shown by the sources, and reported in the run notes: Member transfer handover (`tech:capability/member-transfer-handover`) and Technical Team member selection (`pt:capability/technical-team-member-selection`) `precede` intake (Technical journey map, transfer to a Product Team, stages 3, 4 and 7; Management journey map, stages 1 and 2); order only, since the hand-over sends nothing to intake (guarantee 8). Outside this journey, intake `requires` Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`, precondition 1).

## Links

- Capability entry: [`../capabilities/advancement-outcome-intake.md`](../capabilities/advancement-outcome-intake.md)
- Specification: [`../specifications/advancement-outcome-intake.feature`](../specifications/advancement-outcome-intake.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`transfer-needs-selection-by-the-receiving-team`](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team)
- Decisions: steward survey Human Resources 9 and 10 (Management); Talent Development 5 (Technical); second open register, Confirmation 16; open register mgmt-093 (a transfer or member exchange uses none of the three check capabilities and goes through Advancement outcome intake). Management domain map, Talent retention row.
- Cross-domain contracts it relies on: [`advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes`](../../../technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md) (Technical Team, draft), on the context-map row "Technical Team, Talent retention, Advancement and transfer outcomes"; the Technical Team (Advancement & transfer pathways) owns what is exposed.

## Open questions

1. Settled (guarantee 5; steward survey Human Resources 10). No context-map row carries a move from a team's Membership & hiring to Talent retention; the error code `mgmt.undecided.move-between-teams-not-a-technical-team-outcome` is no longer used here.
2. How a Technical Team skills level maps to a published role (entry, open question 2). Whether a move changes role and pay is settled (guarantee 6; steward survey Human Resources 10), so `mgmt.undecided.outcome-effect-on-role-and-pay` is no longer used here; a move that does not state the role after it raises `mgmt.not-ready.role-after-move-not-stated` (second open register, Confirmation 16, 10 December 2026).
3. Settled (steward survey Human Resources 9): role-changing outcomes cross by name. `mgmt.undecided.individual-or-aggregate-outcome` is no longer used here.
4. No error code covers a move the member has not agreed to (precondition 3) or a move withdrawn before it takes effect (guarantee 7); both are reported in the knock-on notes.
5. Whether the outcome is also passed to Employment & separation, for the agreement and the record of the change of team (entry, open question 4). No output is written for it.
6. The second output rests only on the contributing role's edge in the graph (entry, open question 6).
7. Outside evidence is missing (entry, open question 8); see the run notes.
