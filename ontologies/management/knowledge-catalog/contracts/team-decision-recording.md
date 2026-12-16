---
id: mgmt:catalog/contract/team-decision-recording
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/team-decision-recording
graph_nodes: [mgmt:capability/team-decision-recording]
sources:
  - mgmt:catalog/capability/team-decision-recording
  - mgmt:catalog/specification/team-decision-recording
  - mgmt:catalog/contract/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-064)
---

# Team decision recording: capability contract

**Narrowed (conflict 8, A).** Recording the team's own outcome is one act with the consensus outcome (steward survey decision, Team Management 1): `mgmt:capability/consensus-decision-making` makes the outcome, and the outcome is itself the entry in the Team decision record, with a stable id. This capability is not folded or retired: it keeps the record. It holds the store, stable ids, entries for binding decisions received from outside the team, correction on the record and reopening only by consensus.

Promises the members of the Management Team, and the work that follows a decision, that what the team's decision record shows as a decision the team reached is one it reached by consensus, and that a decision received from outside the team is shown as received; and promises Records management & retention that the team carries out the retention schedule and any legal hold on its decision record. It sits in **Consensus decisions & escalation** (Management Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's consensus outcome | What the team decided by consensus, on which matter, and why. It is the entry; nothing is recorded again | Consensus decisions & escalation (Consensus decision-making) | depends on the decision; held in the team's own records. Open: a decision that names a person (open question 3) | for an own outcome |
| A binding decision received from outside the team | The decision, and who it came from | *Proposed:* Whoever the decision comes from. Open: which sources exist for the Management Team (open question 2) | depends on the decision | for a received decision |
| A correction | That an entry is wrongly recorded, and what it should say | The members of the team | depends on the decision | for a correction |
| The consensus to reopen | That the team has agreed by consensus to reopen a decision | Consensus decisions & escalation (Consensus decision-making) | no | for a reopening |
| *Proposed.* The retention schedule | How long the decision record is kept. Open: no period is recorded | Records management & retention (Business Support Team). Open: no context-map row carries it | no | for disposal |
| A legal hold | That a hold covers the decision record, or has been lifted | *Proposed:* Records management & retention (Business Support Team). Open: no context-map row carries it | no | when a hold is placed or lifted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The entry | The decision with a stable id, marked as the team's consensus outcome or as received | The members of the team; *Proposed:* the subdomain whose matter was decided. Open: no context-map row carries it | depends on the decision |
| *Proposed.* The entry, as work to plan | The decision as a source of work for the team's plan. Open: what passes (entry, open question 6) | Project management (Team Management); Management Team work coordinator | depends on the decision |
| *Proposed.* That the decision record was disposed of, or is kept under a hold | The state of the record under the retention schedule | Consensus decisions & escalation. Open: whether Records management & retention is told | no |

## Preconditions

1. An entry for the team's own decision exists only where the team has reached consensus on the matter (specification, "The team's consensus outcome is the entry"; made true by `mgmt:capability/consensus-decision-making`, common consensus contract, guarantee 1).
2. An entry for a received decision names that it was received and from whom.

## Guarantees

1. The team's consensus outcome is the entry in the decision record, with a stable id, and no separate recording act follows it ("The team's consensus outcome is the entry").
2. A matter the team has not reached consensus on is never shown as a decision the team reached by consensus ("A matter without consensus has no entry").
3. A binding decision received from outside the team is entered with a stable id and shown as received, never as the team's consensus ("A binding decision received from outside the team").
4. A correction is made on the record and the entry keeps its stable id ("A correction is made on the record").
5. A decision is reopened only by the team's consensus; until then the entry stands ("A decision is reopened only by consensus").
6. The decision record is not disposed of while a legal hold covers it; the team carries out the hold on the record it keeps ("A legal hold suspends disposal").
7. The record decides nothing: it does not make, change or approve a decision, and it holds no member's individual position (entry, Roles and Personal data; no scenario).

## Error behaviour

Codes already in `errors.md` are reused; one is new and proposed in this contract's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An own-decision entry is asked for and the team has not reached consensus on the matter | `mgmt.not-ready.no-consensus-decision-to-record` | Nothing is shown as a decision the team reached (guarantee 2) | Take the matter to the team's consensus decision |
| *Proposed.* A decision is looked for and the record holds none for the matter | `mgmt.not-found.team-decision-not-recorded` | Nothing is returned as a decision | Check with Consensus decision-making whether the team has decided the matter |
| A decision is asked to be reopened and the team has not reached consensus to reopen it | `mgmt.declined.decision-reopening-without-consensus` (new) | The entry stands (guarantee 5) | Take the reopening to the team's consensus decision |
| Disposal is asked for and a legal hold covers the record | `mgmt.declined.decision-record-under-legal-hold` | The record is kept (guarantee 6) | Wait for Records management & retention to lift the hold |
| *Proposed.* Disposal is asked for and the retention schedule sets no period for the decision record | `mgmt.undecided.decision-record-retention-period` | The record is kept | Stops and raises the open question with Records management & retention |
| *Proposed.* The outcome to enter was decided by the CEO or the CTO (after a deadlock, or a decision on Governance's list) and not by the team's consensus | `mgmt.undecided.executive-outcome-recording` | It is not shown as a decision the team reached by consensus (guarantee 2). Open: whether and how it is entered | Stops and raises the open question (open question 1) |
| *Proposed.* The decision to enter names a person or concerns a person's employment | `mgmt.undecided.decision-record-naming-a-person` | Open: no source says what the record may hold | Stops and raises the open question (open question 3) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (point 1, as far as the Management domain map extends consensus to this team): precondition 1 and guarantees 2 and 5.
- Management domain map, Decisions from review, "How far do legal holds and the retention schedule reach?": guarantee 6. No catalog entry states this rule yet; it belongs to Records management & retention (Business Support Team).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Consensus decision-making (`mgmt:capability/consensus-decision-making`) | triggers | Team decision recording | The consensus outcome is the entry, with an edge from consensus-decision-making (steward survey decision, conflict 8, option A); the graph holds it as `triggers` |
| Team decision recording | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 1: only a decision the team reached by consensus is recorded (common consensus decision-making contract, guarantee 1); kept alongside the `triggers` row above |
| Team decision recording | precedes | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Stage 5 before stage 6 (journey map). Mere order |
| Team decision recording | precedes | Hiring procedures (`mgmt:capability/hiring-procedures`) | As above |
| Team decision recording | precedes | Pay and reward decisions (`mgmt:capability/pay-and-reward-decisions`) | As above |
| Team decision recording | precedes | Benefits programme design (`mgmt:capability/benefits-programme-design`) | As above |
| Team decision recording | precedes | Collective separation measures (`mgmt:capability/collective-separation-measures`) | As above |
| Workforce planning (`mgmt:capability/workforce-planning`) | precedes | Team decision recording | Journey stage 4 before stage 5 (graph note) |
| Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`) | precedes | Team decision recording | Stage 6 before stage 7: the resolution is recorded after it is given (graph note) |
| Own-deadlock handling (`mgmt:capability/own-deadlock-handling`) | precedes | Team decision recording | The outcome of the deadlock is recorded after it (stage 6 before stage 7; `mgmt:journey/mgmt-own-deadlock` stage 4 before 5). Mere order: how a CEO or CTO outcome is recorded is open (graph note) |
| Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | requires | Team decision recording | An announcement of a decision is drafted from the recorded decision; the agreement of the frameworks is recorded at stage 5 (graph note) |
| Team decision recording | precedes | Team work planning (`mgmt:capability/team-work-planning`) | Stage 5 before stage 6; the recorded decision passes as work to plan. Not `requires`: whether work rests on the consensus or the confirmed record is open (graph note) |

## Links

- Capability entry: [`../capabilities/team-decision-recording.md`](../capabilities/team-decision-recording.md)
- Specification: [`../specifications/team-decision-recording.feature`](../specifications/team-decision-recording.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?", "How do the executives fit a Management Team that decides by consensus?", "Who may request a legal hold?" and "How far do legal holds and the retention schedule reach?".
- The same capability in another team: [Team decision log](../../../business-support/knowledge-catalog/contracts/team-decision-log.md) (Business Support Team); the Product Team's Team decision record is unchanged.
- Cross-domain contracts it relies on: none exists. No context-map row links Records management & retention, or the subdomain whose matter was decided, to Consensus decisions & escalation.

## Open questions

1. How an outcome the CEO or the CTO decided is entered: after a deadlock of the team, on an escalated deadlock, or as a decision on Governance's list. For a hiring decision the outcome is direction to the team; whether direction is entered is not stated.
2. Which binding decisions the Management Team receives from outside the team, and from whom. The conflict 8 wording keeps a home for them; no source lists any for this team.
3. Whether a decision that names a person or concerns employment is entered here, and how personal data in the record is limited.
4. What a correction leaves visible on the record (for example the earlier wording); not stated.
5. No retention period is recorded for the decision record; no context-map row carries the schedule or a hold; whether Records management & retention is told of a disposal.
6. What passes to Project management as work to plan, and whether Human Resources is told (no context-map row).
7. *Settled (conflict 8, A):* the graph holds `triggers` from Consensus decision-making, with `requires` the other way (Related capabilities).
8. Guarantee 7 has no scenario.
