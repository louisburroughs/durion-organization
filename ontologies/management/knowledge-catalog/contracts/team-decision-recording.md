---
id: mgmt:catalog/contract/team-decision-recording
status: draft
steward: TBD
version: 0.1.0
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
---

# Team decision recording: capability contract

**To be retired.** Recording a team's decision is one act with the consensus outcome, and this capability folds into Consensus decision-making (steward survey decision, Team Management 1). This contract stands until the graph change is made.

Promises the members of the Management Team, and the work that follows a decision, that what the team's decision record shows as a decision is one the team reached by consensus, with its reasoning, in wording the members confirmed; and promises Records management & retention that the team carries out the retention schedule and any legal hold on its decision record. It sits in **Consensus decisions & escalation** (Management Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision | What the team decided by consensus, and on which matter | Consensus decisions & escalation (Consensus decision-making) | depends on the decision; held in Consensus decisions & escalation, the team's own records. Open: a decision that names a person (open question 3) | always |
| The reasoning behind the decision | Why the team decided as it did. Open: what it must cover (entry, open question 4). Never a member's individual position | Consensus decisions & escalation (the team's discussion) | depends on the decision | always |
| The confirmation of the record | That the members have confirmed the drafted record says what they decided. Open: whether every member must (entry, open question 3) | The members of the team; Management Team consensus facilitator (candidate) | no | always, before the record stands |
| The retention schedule | How long the decision record is kept. Open: no period is recorded | Records management & retention (Business Support Team). Open: no context-map row carries it | no | for disposal |
| A legal hold | That a hold covers the decision record, or has been lifted | Records management & retention (Business Support Team). Open: no context-map row carries it | no | when a hold is placed or lifted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded decision | The decision and the reasoning behind it, in confirmed wording | The members of the team; the subdomain whose matter was decided (in this journey Talent acquisition, Human Resources. Open: no context-map row carries it) | depends on the decision |
| The recorded decision, as work to plan | The decision as a source of work for the team's plan. Open: what passes (entry, open question 10) | Project management (Team Management); Management Team work coordinator | depends on the decision |
| That the decision record was disposed of, or is kept under a hold | The state of the record under the retention schedule | Consensus decisions & escalation. Open: whether Records management & retention is told | no |

## Preconditions

1. The team has reached consensus on the matter (specification, "A decision the team reached by consensus is recorded with its reasoning"; made true by `mgmt:capability/consensus-decision-making`, common consensus contract, guarantee 1).
2. The members have confirmed that the drafted record says what they decided (same scenario; graph, mode reason). Needed for the record to stand; drafting comes before it.

## Guarantees

1. A decision the team reached by consensus is held in the team's decision record with the reasoning behind it, in the confirmed wording; the members can find it and later work can rely on it ("A decision the team reached by consensus is recorded with its reasoning").
2. A drafted record the members have not confirmed is not shown as the team's record ("A drafted record does not stand until the members have confirmed it").
3. A matter the team has not reached consensus on is never shown as a decision the team reached by consensus ("A matter without consensus is not recorded as a decision the team reached").
4. The decision record is not disposed of while a legal hold covers it; the team carries out the hold on the record it keeps ("A legal hold suspends disposal of the decision record").
5. Recording decides nothing: it does not make, change or approve the team's decision, and it holds no member's individual position (entry, Roles and Personal data; no scenario).

## Error behaviour

Every code below is new and proposed in this contract's notes; none is in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A record is asked for and the team has not reached consensus on the matter | `mgmt.not-ready.no-consensus-decision-to-record` | Nothing is recorded as a decision the team reached (guarantee 3) | Take the matter to the team's consensus decision |
| A drafted record is asked to stand, or to be relied on, and the members have not confirmed it | `mgmt.not-ready.decision-record-not-confirmed` | The draft is not the team's record (guarantee 2) | Have the members confirm the record |
| The members do not accept that a draft says what they decided | `mgmt.declined.decision-record-wording-not-accepted` | The draft does not stand | Correct the draft and propose it again |
| A decision is looked for and the record holds none for the matter | `mgmt.not-found.team-decision-not-recorded` | Nothing is returned as a decision | Check with Consensus decision-making whether the team has decided the matter |
| Disposal is asked for and a legal hold covers the record | `mgmt.declined.decision-record-under-legal-hold` | The record is kept (guarantee 4) | Wait for Records management & retention to lift the hold |
| Disposal is asked for and the retention schedule sets no period for the decision record | `mgmt.undecided.decision-record-retention-period` | The record is kept | Stops and raises the open question with Records management & retention |
| The outcome to record was decided by the CEO or the CTO (after a deadlock, or a decision on Governance's list) and not by the team's consensus | `mgmt.undecided.executive-outcome-recording` | It is not shown as a decision the team reached by consensus (guarantee 3). Open: whether and how it is recorded | Stops and raises the open question (open question 2) |
| The decision to record names a person or concerns a person's employment | `mgmt.undecided.decision-record-naming-a-person` | Open: no source says what the record may hold | Stops and raises the open question (open question 3) |
| A recorded decision is to be revisited, changed or replaced | `mgmt.undecided.recorded-decision-revisiting` | Open: the recorded decision stays as it is | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (point 1, as far as the Management domain map extends consensus to this team): precondition 1 and guarantee 3.
- Management domain map, Decisions from review, "How far do legal holds and the retention schedule reach?": guarantee 4. No catalog entry states this rule yet; it belongs to Records management & retention (Business Support Team).

## Related capabilities

Edges to capabilities of `mgmt:journey/people-strategy-and-workforce-planning` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team decision recording | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 1: only a decision the team reached by consensus is recorded (stage 5) |
| Team decision recording | precedes | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Stage 5 before stage 6 (journey map). Mere order: no source says the carrying of the plan waits for the record and not just for the consensus (open question 6) |
| Team decision recording | precedes | Hiring procedures (`mgmt:capability/hiring-procedures`) | As above |
| Team decision recording | precedes | Pay and reward decisions (`mgmt:capability/pay-and-reward-decisions`) | As above |
| Team decision recording | precedes | Benefits programme design (`mgmt:capability/benefits-programme-design`) | As above |
| Team decision recording | precedes | Collective separation measures (`mgmt:capability/collective-separation-measures`) | As above |

No edge is reported to People strategy or Workforce planning: they come before Consensus decision-making (stages 3 and 4), not before this capability directly.

## Links

- Capability entry: [`../capabilities/team-decision-recording.md`](../capabilities/team-decision-recording.md)
- Specification: [`../specifications/team-decision-recording.feature`](../specifications/team-decision-recording.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review, "How do the Management, Business Support and Technical Teams run themselves?", "How are the Management Team's own deadlocks resolved?", "How do the executives fit a Management Team that decides by consensus?", "Who may request a legal hold?" and "How far do legal holds and the retention schedule reach?".
- The same capability in another team: [Team decision log](../../../business-support/knowledge-catalog/contracts/team-decision-log.md) (Business Support Team).
- Cross-domain contracts it relies on: none exists. No context-map row links Records management & retention, or the subdomain whose matter was decided, to Consensus decisions & escalation.

## Open questions

1. No context-map row carries the retention schedule or a legal hold from Records management & retention (Business Support Team) to Consensus decisions & escalation, so no cross-domain contract was written and the tool design has no event.
2. How an outcome the CEO or the CTO decided is recorded: after a deadlock of the team, on an escalated deadlock, or as a decision on Governance's list. Two journeys use this capability for it. For a hiring decision the outcome is direction to the team; whether direction is recorded is not stated.
3. Whether a decision that names a person or concerns employment is recorded here, and how personal data in the record is limited ("personal data stays inside this domain", Human Resources).
4. Whether every member must confirm a record. The tool design names the capability's candidate owner as approver.
5. No retention period is recorded for the decision record.
6. Whether work that carries a decision out rests on the consensus or on the confirmed record. The graph says "later work can rely on" the record; the journey only orders the stages.
7. No context-map row carries the recorded decision to the domain whose matter was decided (in this journey Human Resources); what passes to Project management as work to plan is not recorded either (same domain, so no contract is needed for it).
8. *Settled (steward survey decision, Team Management 1):* one act; the consensus outcome is the decision record.
9. How a recorded decision is revisited, changed or replaced, and whether a decision has statuses.
10. Whether Records management & retention is told that a record was disposed of or kept under a hold.
11. Guarantee 5 has no scenario.
